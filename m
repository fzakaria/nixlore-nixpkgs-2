From: "Daniel Fullmer" <danielrf12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] chromium-extensions: fixup manifest.json
Date: Mon, 14 Sep 2020 22:51:12 +0000
Message-ID: <98014.patch.e0174219be0a@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014/commits/e0174219be0ac2db5553fc0bfd5b0fbd15136f09
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../chromium-extensions/build-chromium-extension.nix     | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/misc/chromium-extensions/build-chromium-extension.nix b/pkgs/misc/chromium-extensions/build-chromium-extension.nix
index 3d4ab3709c96..648df65722f9 100644
--- a/pkgs/misc/chromium-extensions/build-chromium-extension.nix
+++ b/pkgs/misc/chromium-extensions/build-chromium-extension.nix
@@ -30,5 +30,14 @@
       installCheckPhase = ''
         test -e $out/manifest.json || (echo "INVALID EXTENSION: missing manifest.json" && exit 1)
       '';
+
+      # Filter out "key" and "update_url" entries from manifest.json
+      fixupPhase = ''
+        tmpmanifest=$(mktemp)
+        ${stdenv.lib.getBin pkgs.jq}/bin/jq \
+          'with_entries(.|select((.key != "key") and (.key != "update_url")))' \
+          $out/manifest.json >$tmpmanifest
+        mv $tmpmanifest $out/manifest.json
+      '';
     });
 }
