From: "BrinkOfBailout" <brinkofbailout@i2pmail.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Added simple test to check for presence of site on port 3000
Date: Sat, 12 Nov 2022 21:28:54 +0000
Message-ID: <200941.patch.7c367b92b711@nixpkgs.nixlore.dev>
In-Reply-To: <200941@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941/commits/7c367b92b71140dee9c9a52a457af15bdd2d15d3
X-GitHub-Login: brinkofbailout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/keyoxide-web.nix        | 136 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-apps/keyoxide-web.nix         |  20 +++
 pkgs/servers/web-apps/keyoxide-web/deps-hash  |   2 +-
 .../web-apps/keyoxide-web/package-hash        |   2 +-
 pkgs/servers/web-apps/keyoxide-web/version    |   2 +-
 7 files changed, 161 insertions(+), 3 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/keyoxide-web.nix
 create mode 100644 nixos/tests/web-apps/keyoxide-web.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 67d9266b49f2..23c9b2f9dbaa 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1108,6 +1108,7 @@
   ./services/web-apps/jirafeau.nix
   ./services/web-apps/jitsi-meet.nix
   ./services/web-apps/keycloak.nix
+  ./services/web-apps/keyoxide-web.nix
   ./services/web-apps/komga.nix
   ./services/web-apps/lemmy.nix
   ./services/web-apps/invidious.nix
diff --git a/nixos/modules/services/web-apps/keyoxide-web.nix b/nixos/modules/services/web-apps/keyoxide-web.nix
new file mode 100644
index 000000000000..d997c71f562c
--- /dev/null
+++ b/nixos/modules/services/web-apps/keyoxide-web.nix
@@ -0,0 +1,136 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let cfg = config.services.keyoxide-web;
+in {
+  options.services.keyoxide-web = {
+    enable = mkEnableOption (mdDoc "A modern, secure and privacy-friendly platform to establish your decentralized online identity");
+
+    port = mkOption {
+      description = mdDoc "The port of the file server";
+      type = types.port;
+      default = 3000;
+    };
+    domain = mkOption {
+      description = mdDoc "The domain on which the instance is hosted";
+      example = "keyoxide.org";
+      type = types.str;
+    };
+    onionUrl = mkOption {
+      description = mdDoc "The onion URL that points to the same instance";
+      example = "keyoxide3hd2j9djj.onion";
+      type = types.str;
+    };
+    proxyHostname = mkOption {
+      description = mdDoc "The hostname of the doip-proxy instance to use";
+      type = types.str;
+    };
+    profileOne = {
+      name = mkOption {
+        description = mdDoc "The name of the first profile to hightlight on the main page";
+        type = types.str;
+        default = "";
+      };
+      description = mkOption {
+        description = mdDoc "The subtitle of the first profile to hightlight on the main page";
+        type = types.str;
+        default = "";
+      };
+      fingerprint = mkOption {
+        description = mdDoc "The fingerprint of the first profile to hightlight on the main page";
+        type = types.str;
+        default = "";
+      };
+    };
+    profileTwo = {
+      name = mkOption {
+        description = mdDoc "The name of the second profile to hightlight on the main page";
+        type = types.str;
+        default = "";
+      };
+      description = mkOption {
+        description = mdDoc "The subtitle of the second profile to hightlight on the main page";
+        type = types.str;
+        default = "";
+      };
+      fingerprint = mkOption {
+        description = mdDoc "The fingerprint of the second profile to hightlight on the main page";
+        type = types.str;
+        default = "";
+      };
+    };
+    profileThree = {
+      name = mkOption {
+        description = mdDoc "The name of the third profile to hightlight on the main page";
+        type = types.str;
+        default = "";
+      };
+      description = mkOption {
+        description = mdDoc "The subtitle of the third profile to hightlight on the main page";
+        type = types.str;
+        default = "";
+      };
+      fingerprint = mkOption {
+        description = mdDoc "The fingerprint of the third profile to hightlight on the main page";
+        type = types.str;
+        default = "";
+      };
+    };
+    user = mkOption {
+      type = types.str;
+      default = "keyoxide-web";
+      description = "The user as which to run Keyoxide-web.";
+    };
+    group = mkOption {
+      type = types.str;
+      default = cfg.user;
+      description = "The group as which to run Keyoxide-web.";
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.services.keyoxide-web = {
+      description = "Keyoxide Web service";
+      documentation = "https://docs.keyoxide.org/";
+
+      wantedBy = [ "multi-user.target" ];
+      requires = [ "networking.target" ];
+      after = requires;
+
+      environment = {
+        PORT = cfg.port;
+        DOMAIN = cfg.domain;
+        ONION_URL = cfg.onionUrl;
+        PROXY_HOSTNAME = cfg.proxyHostname;
+        KX_HIGHLIGHTS_1_NAME = cfg.profileOne.name;
+        KX_HIGHLIGHTS_1_DESCRIPTION = cfg.profileOne.description;
+        KX_HIGHLIGHTS_1_FINGERPRINT = cfg.profileOne.fingerprint;
+        KX_HIGHLIGHTS_2_NAME = cfg.profileTwo.name;
+        KX_HIGHLIGHTS_2_DESCRIPTION = cfg.profileTwo.description;
+        KX_HIGHLIGHTS_2_FINGERPRINT = cfg.profileTwo.fingerprint;
+        KX_HIGHLIGHTS_3_NAME = cfg.profileThree.name;
+        KX_HIGHLIGHTS_3_DESCRIPTION = cfg.profileThree.description;
+        KX_HIGHLIGHTS_3_FINGERPRINT = cfg.profileThree.fingerprint;
+      };
+
+      Restart = "on-failure";
+      User = cfg.user;
+      SyslogIdentifier = "keyoxide-web";
+      RestartSec = "10s";
+      ExecStart = "${pkgs.keyoxide-web}/bin/keyoxide-web";
+    };
+
+    users.users.${cfg.user} = {
+      isSystemUser = true;
+      group = cfg.group;
+    };
+
+    users.groups.${cfg.group} = {};
+
+  };
+
+
+  meta.maintainers = with maintainers; [ BrinkOfBailout ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c7aa9ed78ba4..7b4d3685af19 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -316,6 +316,7 @@ in {
   kexec = handleTest ./kexec.nix {};
   keycloak = discoverTests (import ./keycloak.nix);
   keymap = handleTest ./keymap.nix {};
+  keyoxide-web = handleTest ./web-apps/keyoxide-web.nix {};
   knot = handleTest ./knot.nix {};
   komga = handleTest ./komga.nix {};
   krb5 = discoverTests (import ./krb5 {});
diff --git a/nixos/tests/web-apps/keyoxide-web.nix b/nixos/tests/web-apps/keyoxide-web.nix
new file mode 100644
index 000000000000..d46a2e62906b
--- /dev/null
+++ b/nixos/tests/web-apps/keyoxide-web.nix
@@ -0,0 +1,20 @@
+import ../make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "keyoxide-web";
+
+  nodes.machine = { ... }: {
+    services.keyoxide-web = {
+      enable = true;
+      port = 3000;
+    };
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit('keyoxide-web')
+    machine.wait_for_open_port(3000)
+    machine.wait_until_succeeds('curl localhost:3000')
+  '';
+
+  meta.maintainers = with lib.maintainers; [ BrinkOfBailout ];
+})
+
diff --git a/pkgs/servers/web-apps/keyoxide-web/deps-hash b/pkgs/servers/web-apps/keyoxide-web/deps-hash
index b6f0adb0fb19..de3649bdc911 100644
--- a/pkgs/servers/web-apps/keyoxide-web/deps-hash
+++ b/pkgs/servers/web-apps/keyoxide-web/deps-hash
@@ -1 +1 @@
-127hnz1m96jn4ghf2100gbsbrjv6xy83bnf8fmkq5rc7yzjl6cc5
+1fiyzkqbffsl0jflpnwqb66w7j2kpnpxab5qjdbwx5flab4nciac
diff --git a/pkgs/servers/web-apps/keyoxide-web/package-hash b/pkgs/servers/web-apps/keyoxide-web/package-hash
index c97c3ca43af8..bc83fa91f359 100644
--- a/pkgs/servers/web-apps/keyoxide-web/package-hash
+++ b/pkgs/servers/web-apps/keyoxide-web/package-hash
@@ -1 +1 @@
-18z0z277z63apwskm2xyd7pw58bv3jsbihqmwi53l151x0fpmqw7
+1wdz7b5dba0knq8iilkx6j6b0xf4yx99gyf359b04ay9fhsp6ny1
diff --git a/pkgs/servers/web-apps/keyoxide-web/version b/pkgs/servers/web-apps/keyoxide-web/version
index 7921bd0c8927..5b1aaf1e8d82 100644
--- a/pkgs/servers/web-apps/keyoxide-web/version
+++ b/pkgs/servers/web-apps/keyoxide-web/version
@@ -1 +1 @@
-3.4.8
+3.4.18
