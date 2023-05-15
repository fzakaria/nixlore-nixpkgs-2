From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] autoPatchelfHookWithLibGcc: init
Date: Mon, 15 May 2023 08:06:31 +0000
Message-ID: <232000.patch.01068dffbc25@nixpkgs.nixlore.dev>
In-Reply-To: <232000@nixpkgs.nixlore.dev>
References: <232000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232000/commits/01068dffbc250bd4af36e5dcee5c3829ef2fb1ff
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a variant of autoPatchelfHook which includes
`stdenv.cc.cc.libgcc` among the `propagatedBuildInputs`.

This was originally suggested by @vcunat here:

  https://github.com/NixOS/nixpkgs/issues/225963
---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38c1dd12f3df..7ade669ed56e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -192,6 +192,10 @@ with pkgs;
     meta.platforms = lib.platforms.linux;
   } ../build-support/setup-hooks/auto-patchelf.sh;
 
+  autoPatchelfHookWithLibGcc = autoPatchelfHook.overrideAttrs(previousAttrs: {
+    propagatedBuildInputs = (previousAttrs.propagatedBuildInputs or []) ++ [ (stdenv.cc.cc.libgcc or null) ];
+  });
+
   appflowy = callPackage ../applications/office/appflowy { };
 
   appimageTools = callPackage ../build-support/appimage { };
