From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 8.0.0
Date: Tue, 21 Mar 2023 22:46:50 +0000
Message-ID: <221547.c1478693868@nixpkgs.nixlore.dev>
In-Reply-To: <221547@nixpkgs.nixlore.dev>
References: <221547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221547#issuecomment-1478693868
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alyssais have you ever done bisecting using this derivation? Subbing in the source archive with a `fetchFromGitHub` fails because QEMU gets mad if you try to do the official build process from a git repo.

Oh right, yeah.  What I do is run `bash scripts/archive-source.sh /tmp/qemu.tar` in my QEMU checkout in between each bisect iteration, and build the package with this diff:

```diff
diff --git i/pkgs/applications/virtualization/qemu/default.nix w/pkgs/applications/virtualization/qemu/default.nix
index c20a2c53d60..797b8da2385 100644
--- i/pkgs/applications/virtualization/qemu/default.nix
+++ w/pkgs/applications/virtualization/qemu/default.nix
@@ -44,10 +44,8 @@ stdenv.mkDerivation rec {
     + lib.optionalString nixosTestRunner "-for-vm-tests";
   version = "7.2.0";
 
-  src = fetchurl {
-    url = "https://download.qemu.org/qemu-${version}.tar.xz";
-    sha256 = "sha256-W0nOJod0Ta1JSukKiYxSIEo0BuhNBySCoeG+hU7rIVc=";
-  };
+  src = /tmp/qemu.tar;
+  sourceRoot = ".";
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
```
