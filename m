From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] betterlockscreen: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:36:18 +0000
Message-ID: <601787.patch.547011ef924b@nixpkgs.nixlore.dev>
In-Reply-To: <601787@nixpkgs.nixlore.dev>
References: <601787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601787/commits/547011ef924b235788663dc891bd6d249d035d20
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betterlockscreen/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/be/betterlockscreen/package.nix b/pkgs/by-name/be/betterlockscreen/package.nix
index a8808e504a31..ec099e4e4f1c 100644
--- a/pkgs/by-name/be/betterlockscreen/package.nix
+++ b/pkgs/by-name/be/betterlockscreen/package.nix
@@ -1,4 +1,5 @@
 {
+  bashNonInteractive,
   fetchFromGitHub,
   lib,
   makeWrapper,
@@ -50,8 +51,15 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-59Ct7XIfZqU3yaW9FO7UV8SSMLdcZMPRc7WJangxFPo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  buildInputs = [
+    bashNonInteractive # Shebang of betterlockscreen
+  ];
+
   installPhase = ''
     runHook preInstall
 
