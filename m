From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qemu-guest-agent: Nixos test
Date: Mon, 22 Feb 2021 17:39:35 +0000
Message-ID: <114017.patch.9e5f518d5f96@nixpkgs.nixlore.dev>
In-Reply-To: <114017@nixpkgs.nixlore.dev>
References: <114017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114017/commits/9e5f518d5f96b3d10c653f2cb02bd3f53b2e4ef9
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/qemu-guest-agent.nix | 44 ++++++++++++++++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 nixos/tests/qemu-guest-agent.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 89e2ee272284..994b89e3ef69 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -326,6 +326,7 @@ in
   proxy = handleTest ./proxy.nix {};
   pt2-clone = handleTest ./pt2-clone.nix {};
   qboot = handleTestOn ["x86_64-linux" "i686-linux"] ./qboot.nix {};
+  qemu-guest-agent = handleTest ./qemu-guest-agent.nix {};
   quagga = handleTest ./quagga.nix {};
   quorum = handleTest ./quorum.nix {};
   rabbitmq = handleTest ./rabbitmq.nix {};
diff --git a/nixos/tests/qemu-guest-agent.nix b/nixos/tests/qemu-guest-agent.nix
new file mode 100644
index 000000000000..85fcc584d747
--- /dev/null
+++ b/nixos/tests/qemu-guest-agent.nix
@@ -0,0 +1,44 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+let
+  # qemu-ga-execstart = "${pkgs.qemu.ga}/bin/qemu-ga -f /var/run/qemu-ga.pid -m isa-serial";
+  qemu-ga-execstart = "${pkgs.qemu.ga}/bin/qemu-ga -l /var/run/qga.log -f /var/run/qemu-ga.pid";
+
+  print_unit_file = pkgs: unit: pkgs.writeScriptBin "print-${unit}-file" ''
+    #!${pkgs.bash}/bin/bash
+    echo 'UNIT ${unit}: ' 1>&2
+    export UNITFILE=$(systemctl show ${unit}.service | ${pkgs.gnugrep}/bin/grep FragmentPath= | ${pkgs.coreutils}/bin/cut -d= -f2)
+    echo Unit file is : \`$UNITFILE\` 1>&2
+    cat $UNITFILE 1>&2
+    echo 'UNIT FILE END' 1>&2
+  '';
+in
+{
+  name = "qemu-guest-agent";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ shamilton ];
+  };
+
+  nodes = {
+    machine = { pkgs, lib, ... }: {
+      imports = [ ./common/x11.nix ];
+      systemd.services.qemu-guest-agent.serviceConfig.ExecStart = lib.mkForce qemu-ga-execstart;
+      services.qemuGuest.enable = true;
+      environment.systemPackages = with pkgs; [ qemu (print_unit_file pkgs "qemu-guest-agent") ];
+    };
+  };
+
+  testScript = { nodes, ... }: ''
+    start_all()
+    machine.wait_for_x()
+    machine.succeed(
+        "export DISPLAY=:0",
+        "qemu-system-x86_64 &",
+    )
+    machine.succeed("print-qemu-guest-agent-file")
+    machine.succeed("systemctl start qemu-guest-agent.service 1>&2")
+    machine.succeed("systemctl start qemu-guest-agent.socket 1>&2 ")
+    machine.wait_for_unit("qemu-guest-agent.service")
+    machine.succeed("journalctl -xe -u qemu-guest-agent.service 1>&2")
+    machine.succeed("systemctl status qemu-guest-agent.service 1>&2")
+  '';
+})
