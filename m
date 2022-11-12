From: "BrinkOfBailout" <brinkofbailout@i2pmail.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] keyoxide-web 3.4.6 derivation - no jsdom yet
Date: Sat, 12 Nov 2022 21:28:48 +0000
Message-ID: <200941.patch.121e36003ee9@nixpkgs.nixlore.dev>
In-Reply-To: <200941@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941/commits/121e36003ee90fe4f132dde5dc16d5b41063741a
X-GitHub-Login: brinkofbailout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/web-apps/keyoxide-web/default.nix | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/servers/web-apps/keyoxide-web/default.nix

diff --git a/pkgs/servers/web-apps/keyoxide-web/default.nix b/pkgs/servers/web-apps/keyoxide-web/default.nix
new file mode 100644
index 000000000000..bab3e1d58a80
--- /dev/null
+++ b/pkgs/servers/web-apps/keyoxide-web/default.nix
@@ -0,0 +1,61 @@
+{ stdenv
+, lib
+, nodejs-16_x
+, fetchgitLocal
+, fetchYarnDeps
+, mkYarnPackage
+}:
+let
+  nodejs = nodejs-16_x;
+
+  pname = "keyoxide-web";
+  version = "3.4.6";
+
+  src = fetchTarball {
+    url = "https://codeberg.org/keyoxide/${pname}/archive/${version}.tar.gz";
+    sha256 = "1jl93rqc0c1d5kw7yas7kabzwxdzba700gniaqyclbi8gxz5rq85";
+  };
+in
+  mkYarnPackage rec {
+    inherit pname version src nodejs;
+
+    offlineCache = fetchYarnDeps {
+      yarnLock = "${src}/yarn.lock";
+      sha256 = "ePKgLwpJas6krl8i5V5lH0zBM+0CYtTo5k5pduWa93s=";
+    };
+
+    # Make node_modules writable
+    configurePhase = ''
+      cp -r $node_modules node_modules
+      chmod +w node_modules
+    '';
+
+    # Perform custom build phases in package.json
+    #yarn --offline add jsdom --cache-folder ${offlineCache} --modules-folder node_modules
+    buildPhase = ''
+      export HOME=$(mktemp -d)
+      yarn --offline run build
+    '';
+
+    # Manual install similar to Dockerfile method
+    installPhase = ''
+      mkdir $out
+      cp -r package.json $out
+      cp -r dist $out
+      cp -r content $out
+      cp -r views $out
+      cp -r static $out
+    '';
+
+    # Need to install jsdom somehow
+
+    doDist = false;
+
+    meta = with lib; {
+      homepage = "https://keyoxide.org";
+      description = "A modern, secure and decentralized platform to prove your online identity.";
+      license = licenses.agpl3Only;
+      maintainers = with maintainers; [ brinkofbailout ];
+    };
+  }
+
