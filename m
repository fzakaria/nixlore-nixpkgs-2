From: =?utf-8?q?Pawe=C5=82_Kruszewski?= <kruszewsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: use ldd compatible with target system #141019
Date: Tue, 12 Oct 2021 21:27:27 +0000
Message-ID: <141413.patch.af48cf2b806f@nixpkgs.nixlore.dev>
In-Reply-To: <141413@nixpkgs.nixlore.dev>
References: <141413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141413/commits/af48cf2b806fd4a9d2c6c23989edc49221a6372a
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CR OK, additionally tested following on NixOS 21.05:
>   * [x]  x86_64-linux
> * [x]  For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
> * [x]  Tested execution of all binary files (usually in `./result/bin/`)

Fixed: #141019

Thank your @arkivm !
---
 pkgs/applications/version-management/bcompare/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
index f199a062e81c..f3bd18eb32bd 100644
--- a/pkgs/applications/version-management/bcompare/default.nix
+++ b/pkgs/applications/version-management/bcompare/default.nix
@@ -1,4 +1,4 @@
-{ lib, autoPatchelfHook, bzip2, cairo, coreutils, fetchurl, gdk-pixbuf, pango, gtk2, kcoreaddons, ki18n, kio, kservice
+{ lib, autoPatchelfHook, bzip2, cairo, coreutils, fetchurl, gdk-pixbuf, glibc, pango, gtk2, kcoreaddons, ki18n, kio, kservice
 , stdenv, runtimeShell, unzip
 }:
 
@@ -41,6 +41,7 @@ let
 
       substituteInPlace $out/bin/${pname} \
         --replace "/usr/lib/beyondcompare" "$out/lib/beyondcompare" \
+        --replace "ldd" "${glibc.out}/bin/ldd" \
         --replace "/bin/bash" "${runtimeShell}"
 
       # Create symlink bzip2 library
