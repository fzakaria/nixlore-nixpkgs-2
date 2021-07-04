From: "Mathijs Kwik" <mathijs@bluescreen303.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests: add case for ssh with kerberos
Date: Sun, 04 Jul 2021 20:14:02 +0000
Message-ID: <129270.patch.8908d46faccb@nixpkgs.nixlore.dev>
In-Reply-To: <129270@nixpkgs.nixlore.dev>
References: <129270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129270/commits/8908d46faccbf3fcc055b34cdf9cfdc2dd5ec4ec
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/openssh-kerberos.nix | 85 ++++++++++++++++++++++++++++++++
 2 files changed, 86 insertions(+)
 create mode 100644 nixos/tests/openssh-kerberos.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f92a9241c506..26ad615651e4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -325,6 +325,7 @@ in
   opensmtpd = handleTest ./opensmtpd.nix {};
   opensmtpd-rspamd = handleTest ./opensmtpd-rspamd.nix {};
   openssh = handleTest ./openssh.nix {};
+  openssh-kerberos = handleTest ./openssh-kerberos.nix {};
   openstack-image-metadata = (handleTestOn ["x86_64-linux"] ./openstack-image.nix {}).metadata or {};
   openstack-image-userdata = (handleTestOn ["x86_64-linux"] ./openstack-image.nix {}).userdata or {};
   opentabletdriver = handleTest ./opentabletdriver.nix {};
diff --git a/nixos/tests/openssh-kerberos.nix b/nixos/tests/openssh-kerberos.nix
new file mode 100644
index 000000000000..50eb75bd980f
--- /dev/null
+++ b/nixos/tests/openssh-kerberos.nix
@@ -0,0 +1,85 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }:
+
+with lib;
+
+let
+  krb5 =
+    { enable = true;
+      domain_realm."ssh.test"   = "SSH.TEST";
+      libdefaults.default_realm = "SSH.TEST";
+      realms."SSH.TEST" =
+        { admin_server = "server.ssh.test";
+          kdc = "server.ssh.test";
+        };
+    };
+
+in
+
+{
+  name = "ssh-with-kerberos";
+
+  nodes = {
+    client = { lib, ... }:
+      { inherit krb5;
+        networking.hostName = "client";
+        networking.domain = "ssh.test";
+
+        programs.ssh.extraConfig = ''
+            GSSAPIAuthentication yes
+        '';
+      };
+
+    server = { lib, config, ...}:
+      { inherit krb5;
+        networking.hostName = "server";
+        networking.domain = "ssh.test";
+
+        networking.firewall.allowedTCPPorts = [
+          88   # kerberos
+        ];
+
+        services.kerberos_server.enable = true;
+        services.kerberos_server.realms."SSH.TEST" = {};
+
+        services.openssh = {
+          enable = true;
+          passwordAuthentication = false;
+          challengeResponseAuthentication = false;
+          extraConfig = ''
+            GSSAPIAuthentication yes
+          '';
+        };
+      };
+  };
+
+  testScript =
+    ''
+      start_all()
+      # set up kerberos database
+      server.succeed(
+          "kdb5_util create -s -r SSH.TEST -P master_key",
+          "systemctl restart kadmind.service kdc.service",
+      )
+      server.wait_for_unit("kadmind.service")
+      server.wait_for_unit("kdc.service")
+
+      # create principals
+      server.succeed(
+          "kadmin.local add_principal -randkey host/server.ssh.test",
+          "kadmin.local add_principal -pw root_pw root",
+      )
+
+      # add principal to keytabs
+      server.succeed("kadmin.local ktadd host/server.ssh.test")
+
+      server.wait_for_unit("sshd.service")
+      server.succeed("cat /etc/ssh/ssh_host_ed25519_key.pub | sed -E 's/(.*) (.*) .*/server \\1 \\2/' > /tmp/shared/known_hosts")
+
+      with subtest("try ssh as root"):
+          client.succeed("mkdir ~/.ssh")
+          client.succeed("cp /tmp/shared/known_hosts /root/.ssh")
+          client.fail("ssh server ls -l /")
+          client.succeed("echo root_pw | kinit -l 00:10")
+          client.succeed("ssh server ls -l /")
+    '';
+})
