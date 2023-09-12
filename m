From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] freebsd.localedef: fix build for freebsd
Date: Tue, 12 Sep 2023 18:30:05 +0000
Message-ID: <254801.patch.3aeb39ed76b3@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/3aeb39ed76b3e4535bf124a49ec433f3b24f8d8f
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/localedef.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/bsd/freebsd/localedef.nix b/pkgs/os-specific/bsd/freebsd/localedef.nix
index 3d8dc0e1554e..c01dd21907b9 100644
--- a/pkgs/os-specific/bsd/freebsd/localedef.nix
+++ b/pkgs/os-specific/bsd/freebsd/localedef.nix
@@ -17,6 +17,8 @@ mkDerivation ({
   preBuild = lib.optionalString (!stdenv.hostPlatform.isFreeBSD) ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${compat}/include -D__unused= -D__pure= -D_WCHAR_T -Dwchar_t=int -Wno-strict-aliasing"
     export NIX_LDFLAGS="$NIX_LDFLAGS -L${compat}/lib"
+  '' + lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
   '';
 
   patches = lib.optionals (!stdenv.hostPlatform.isFreeBSD) [ /${patchesRoot}/localedef.patch ];
