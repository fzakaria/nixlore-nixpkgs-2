From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gpsbabel:_1.7.0_=E2=86=92_1.8.0?=
Date: Tue, 24 May 2022 22:28:57 +0000
Message-ID: <174284.rc881015470@nixpkgs.nixlore.dev>
In-Reply-To: <174284.rc880873538@nixpkgs.nixlore.dev>
References: <174284@nixpkgs.nixlore.dev> <174284.rc880873538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174284#discussion_r881015470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpsbabel/default.nix b/pkgs/applications/misc/gpsbabel/default.nix
> @@ -1,59 +1,97 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, libusb1, qtbase, zlib, IOKit, which, expat }:
> +{ lib, stdenv, fetchFromGitHub, fetchurl, pkg-config, which
> +, qtbase, qmake, qttools, qttranslations, wrapQtAppsHook
> +, libusb1, shapelib, zlib
> +, withGUI ? false, qtserialport
> +, withMapPreview ? (!stdenv.isDarwin), qtwebengine
> +, withDoc ? false, docbook_xml_dtd_45, docbook_xsl, expat, fop, libxml2, libxslt, perl

> Without the ability to turn the build of the docs off, architectures with a broken docs dependency would also lose this package.

With the exception of fop all of these dependencies are super important and a build failure for one of them would cause a big fallout in nixpkgs.

---

IDK why we need the option to not build the docs. Does it take multiple minutes to build? If not then IMO it is just added complexity.
