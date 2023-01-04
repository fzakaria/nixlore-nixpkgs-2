From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/5]_clpm:_do_fixup,_just_don=E2=80=99t_strip?=
Date: Wed, 04 Jan 2023 11:10:19 +0000
Message-ID: <209024.patch.80673bd4119b@nixpkgs.nixlore.dev>
In-Reply-To: <209024@nixpkgs.nixlore.dev>
References: <209024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209024/commits/80673bd4119b4f56313a2bcddc727fe8fa0fd82d
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Less invasive change to the default build process, with the same result.
---
 pkgs/development/tools/clpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
index 4fb1bbf851e9..06623538a3bc 100644
--- a/pkgs/development/tools/clpm/default.nix
+++ b/pkgs/development/tools/clpm/default.nix
@@ -54,8 +54,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  # fixupPhase results in fatal error in SBCL, `Can't find sbcl.core`
-  dontFixup = true;
+  # Stripping binaries results in fatal error in SBCL, `Can't find sbcl.core`
+  dontStrip = true;
 
   meta = with lib; {
     description = "Common Lisp Package Manager";
