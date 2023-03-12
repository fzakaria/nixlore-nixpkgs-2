From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] got: add workarounds for Linux platform
Date: Sun, 12 Mar 2023 20:29:11 +0000
Message-ID: <220891.patch.7e9c475b9c7c@nixpkgs.nixlore.dev>
In-Reply-To: <220891@nixpkgs.nixlore.dev>
References: <220891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220891/commits/7e9c475b9c7c101e59999647328a5584fe14e4be
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/f8f55yg3p69hzywnb4nk3c4b2i0x0h0d-got-0.85/bin/got: error while loading shared libraries: libmd.so.0: cannot open shared object file: No such file or directory

fmt_scaled.c:226:17: warning: implicit declaration of function 'strlcpy'; did you mean 'strncpy'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  226 |                 strlcpy(result, "0B", FMT_SCALED_STRSIZE);
      |                 ^~~~~~~
      |                 strncpy
---
 pkgs/applications/version-management/got/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
index f39d1f5b1240..9f37d5fe13a7 100644
--- a/pkgs/applications/version-management/got/default.nix
+++ b/pkgs/applications/version-management/got/default.nix
@@ -21,11 +21,13 @@ stdenv.mkDerivation rec {
     # Homebrew or MacPorts and hardcodes assumptions about the paths of
     # dependencies which fails the nixpkgs configurePhase.
     substituteInPlace configure --replace 'xdarwin' 'xhomebrew'
+  '' ++ lib.optional stdenv.isLinux ''
+    fgrep -Rl @HOST_FREEBSD_TRUE@ . | xargs sed -e 's,@HOST_FREEBSD_TRUE@,,' -i
   '';
 
   patches = [ ./darwin.patch ];
 
-  preBuild = ''
+  preBuild = lib.optionals stdenv.isDarwin ''
     buildFlagsArray+=(CFLAGS="-DHAVE_STRLCPY=1 -DHAVE_STRLCAT=1 -DHAVE_STRNSTR=1 -DHAVE_STRMODE=1")
   '';
 
