From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] aspectj: enable strictDeps
Date: Sat, 12 Dec 2026 20:24:17 +0000
Message-ID: <601527.patch.0b0ad4838707@nixpkgs.nixlore.dev>
In-Reply-To: <601527@nixpkgs.nixlore.dev>
References: <601527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601527/commits/0b0ad48387071335763a9dfc0a1c34a8c52b2ade
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/aspectj/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/as/aspectj/package.nix b/pkgs/by-name/as/aspectj/package.nix
index 744ade323008..0f0e975c21ad 100644
--- a/pkgs/by-name/as/aspectj/package.nix
+++ b/pkgs/by-name/as/aspectj/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  bashNonInteractive,
   jre,
 }:
 
@@ -13,6 +14,7 @@ stdenvNoCC.mkDerivation {
   pname = "aspectj";
   inherit version;
 
+  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
@@ -24,6 +26,10 @@ stdenvNoCC.mkDerivation {
 
   nativeBuildInputs = [ jre ];
 
+  buildInputs = [
+    bashNonInteractive # Shebangs of aj, aj5, ajc and ajdoc
+  ];
+
   installPhase = ''
     runHook preInstall
 
