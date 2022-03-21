From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjxl-0.6.1 fails to build on i686 architechture in nixos-unstable
Date: Mon, 21 Mar 2022 09:51:15 +0000
Message-ID: <154832.c1073696884@nixpkgs.nixlore.dev>
In-Reply-To: <154832@nixpkgs.nixlore.dev>
References: <154832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154832#issuecomment-1073696884
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be a side-effect of excessive precision on i387 FPU: https://gcc.gnu.org/wiki/FAQ#PR323

The following hack allows me to build `pkgsi686Linux.libjxl` successfully:

```diff
--- a/pkgs/development/libraries/libjxl/default.nix
+++ b/pkgs/development/libraries/libjxl/default.nix
@@ -49,6 +49,8 @@ stdenv.mkDerivation rec {
     })
   ];

+  NIX_CFLAGS_COMPILE = [ "-msse" "-mfpmath=sse" ];
+
   nativeBuildInputs = [
     asciidoc # for docs
     cmake
```
