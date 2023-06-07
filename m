From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Wrap evcxr_jupyter also
Date: Wed, 07 Jun 2023 07:20:18 +0000
Message-ID: <236407.patch.9e2cef969d9c@nixpkgs.nixlore.dev>
In-Reply-To: <236407@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407/commits/9e2cef969d9c73d8454da3ae60b81c337055a1ea
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/evcxr/default.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
index be72a0ba9b72..0760a69a0c62 100644
--- a/pkgs/development/interpreters/evcxr/default.nix
+++ b/pkgs/development/interpreters/evcxr/default.nix
@@ -46,12 +46,18 @@ in
 evcxr.overrideAttrs (oldAttrs: {
   passthru = (oldAttrs.passthru or {}) // {
     withPackages = packageNames:
-      runCommand "evcxr" { buildInputs = [makeWrapper]; } ''
+      runCommand "evcxr" {
+        buildInputs = [makeWrapper];
+
+        makeWrapperArgs = [
+          "--set" "EVCXR_CONFIG_DIR" "${withPackages.evcxrConfigDir packageNames}"
+          "--set" "CARGO_HOME" "${cargoHome packageNames}"
+          "--prefix" "PATH" ":" "${lib.makeBinPath [rustc cargo]}"
+        ];
+      } ''
         mkdir -p $out/bin
-        makeWrapper ${evcxr}/bin/evcxr $out/bin/evcxr \
-          --set EVCXR_CONFIG_DIR ${withPackages.evcxrConfigDir packageNames} \
-          --set CARGO_HOME ${cargoHome packageNames} \
-          --prefix PATH : ${lib.makeBinPath [rustc cargo]}
+        makeWrapper ${evcxr}/bin/evcxr $out/bin/evcxr $makeWrapperArgs
+        makeWrapper ${evcxr}/bin/evcxr_jupyter $out/bin/evcxr_jupyter $makeWrapperArgs
       '';
-    };
+  };
 })
