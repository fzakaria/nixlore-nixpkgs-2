From: "John D. Boy" <2187261+jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] croodle: init at 0.6.2
Date: Sat, 08 Jul 2023 14:09:42 +0000
Message-ID: <242287.patch.8dcb741e56c0@nixpkgs.nixlore.dev>
In-Reply-To: <242287@nixpkgs.nixlore.dev>
References: <242287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242287/commits/8dcb741e56c04a2fde5367c96c2f3442988dd2e9
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/croodle/default.nix | 68 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/servers/web-apps/croodle/default.nix

diff --git a/pkgs/servers/web-apps/croodle/default.nix b/pkgs/servers/web-apps/croodle/default.nix
new file mode 100644
index 000000000000..a188e3217fcc
--- /dev/null
+++ b/pkgs/servers/web-apps/croodle/default.nix
@@ -0,0 +1,68 @@
+{ lib
+, fetchurl
+, nixosTests
+, stdenvNoCC
+, writeText
+, dataDir ? "/var/lib/croodle"
+, debug ? false
+}:
+
+let
+  configFile = writeText "croodle-config.php" ''
+    <?php
+
+    return array(
+      /*
+       * dataDir (String)
+       * relative or absolute path to folder where polls are stored
+       */
+      'dataDir' => getenv('CROODLE__DATA_DIR') ?: '${dataDir}/',
+
+      /*
+       * debug (Boolean)
+       * controls Slim debug mode
+       */
+      'debug' => getenv('CROODLE__DEBUG') ?: ${lib.boolToString debug}
+    );
+  '';
+
+in
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "croodle";
+  version = "0.6.2";
+
+  src = fetchurl {
+    url = "https://github.com/jelhan/croodle/releases/download/v${finalAttrs.version}/croodle-v${finalAttrs.version}.tar.gz";
+    hash = "sha256-uqFrXO0GhR9Ph7Y8OtlJONC/TjFZ4laXFYQaic31UxQ=";
+  };
+
+  sourceRoot = ".";
+
+  postPatch = ''
+    rm -rf data
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    rm env-vars
+    mkdir -p $out/share/croodle
+    cp -r * $out/share/croodle
+    cp ${configFile} $out/share/croodle/api/config.php
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) croodle;
+  };
+
+  meta = with lib; {
+    description = "A web application to schedule a date or to do a poll on a general topics.";
+    homepage = "https://github.com/jelhan/croodle";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jboy ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1902bf5f38e..6c4ff10cbe8b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18414,6 +18414,8 @@ with pkgs;
 
   confluent-platform = callPackage ../servers/confluent-platform { };
 
+  croodle = callPackage ../servers/web-apps/croodle { };
+
   ctags = callPackage ../development/tools/misc/ctags { };
 
   ctagsWrapped = callPackage ../development/tools/misc/ctags/wrapped.nix { };
