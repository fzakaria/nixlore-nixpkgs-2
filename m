From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rofi-pulse-select: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:57:43 +0000
Message-ID: <601577.patch.5791202c0458@nixpkgs.nixlore.dev>
In-Reply-To: <601577@nixpkgs.nixlore.dev>
References: <601577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601577/commits/5791202c04587f93c597f83a4ad5b9a32e55c44b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-pulse-select/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ro/rofi-pulse-select/package.nix b/pkgs/by-name/ro/rofi-pulse-select/package.nix
index da9e67951c68..2ccd7d44b72f 100644
--- a/pkgs/by-name/ro/rofi-pulse-select/package.nix
+++ b/pkgs/by-name/ro/rofi-pulse-select/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   fetchFromGitLab,
   lib,
+  bashNonInteractive,
   makeWrapper,
   ponymix,
   rofi-unwrapped,
@@ -34,7 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
+  # Shebang of rofi-pulse-select
+  buildInputs = [ bashNonInteractive ];
 
   meta = {
     description = "Rofi-based interface to select source/sink (aka input/output) with PulseAudio";
