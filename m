From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] polybar-pulseaudio-control: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:47:44 +0000
Message-ID: <601501.patch.2787aee0a460@nixpkgs.nixlore.dev>
In-Reply-To: <601501@nixpkgs.nixlore.dev>
References: <601501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601501/commits/2787aee0a46046cbd172f1c0135858801a2c130f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polybar-pulseaudio-control/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/po/polybar-pulseaudio-control/package.nix b/pkgs/by-name/po/polybar-pulseaudio-control/package.nix
index ad5727e1723c..45ecf0a5e578 100644
--- a/pkgs/by-name/po/polybar-pulseaudio-control/package.nix
+++ b/pkgs/by-name/po/polybar-pulseaudio-control/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   bash,
+  bashNonInteractive,
   coreutils,
   fetchFromGitHub,
   gnused,
@@ -24,7 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontConfigure = true;
   dontBuild = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
+  # Shebang of pulseaudio-control
+  buildInputs = [ bashNonInteractive ];
 
   installPhase = ''
     runHook preInstall
