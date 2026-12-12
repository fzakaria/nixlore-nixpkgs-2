From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] craft-fonts: 0-unstable-2026-10-25 -> 0-unstable-2026-11-15
Date: Sat, 12 Dec 2026 19:44:30 +0000
Message-ID: <601496.patch.747afddae606@nixpkgs.nixlore.dev>
In-Reply-To: <601496@nixpkgs.nixlore.dev>
References: <601496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601496/commits/747afddae60640bd5319a7b636d66d53df76ceda
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.2-sol)
---
 pkgs/by-name/cr/craft-fonts/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/craft-fonts/package.nix b/pkgs/by-name/cr/craft-fonts/package.nix
index f6e17b329280..f69b477c93c3 100644
--- a/pkgs/by-name/cr/craft-fonts/package.nix
+++ b/pkgs/by-name/cr/craft-fonts/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "craft-fonts";
-  version = "0-unstable-2026-10-25";
+  version = "0-unstable-2026-11-15";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -15,8 +15,8 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitHub {
     owner = "storytold";
     repo = "craft-fonts";
-    rev = "aced4137c022f1f587624d48e81ec77e1914a9cc";
-    hash = "sha256-5GjvL6EMCtOzK1/XbbzuBJDYpHC4SfBbOpGbPRjeME8=";
+    rev = "cc9269cd8d8258785dac603fba3122e5d2556795";
+    hash = "sha256-UkHBp/wbax4NqoOQqPRvJ4l3sbv0nG8qV/EqXE6kUAU=";
   };
 
   nativeBuildInputs = [ installFonts ];
@@ -25,6 +25,7 @@ stdenvNoCC.mkDerivation {
   # so mirror upstream's tree here, symlinking to the fonts installFonts installed
   # instead of copying them, so each font only exists once in $out.
   postInstall = ''
+    install -Dm644 -t "$out/share/doc/craft-fonts" ATTRIBUTION.md LICENSE-MIT LICENSE-APACHE
     install -d $out/fonts
     install -m644 fonts/manifest.txt $out/fonts/
     install -m644 fonts/simplified-chinese-manifest.txt $out/fonts/
