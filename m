From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-options-doc: fix on darwin
Date: Wed, 26 Oct 2022 02:29:19 +0000
Message-ID: <185351.c1291412227@nixpkgs.nixlore.dev>
In-Reply-To: <185351@nixpkgs.nixlore.dev>
References: <185351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185351#issuecomment-1291412227
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed wording, but seems that it's failing to build for another reason:
```
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15413:121: error: ID "setup-hook-autoconf" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11711:41: error: first occurrence of ID "setup-hook-autoconf"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15425:121: error: ID "setup-hook-automake" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11703:41: error: first occurrence of ID "setup-hook-automake"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15432:129: error: ID "setup-hook-autopatchelfhook" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11767:49: error: first occurrence of ID "setup-hook-autopatchelfhook"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15474:116: error: ID "breakpointhook" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11791:36: error: first occurrence of ID "breakpointhook"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15516:107: error: ID "cmake" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11864:27: error: first occurrence of ID "cmake"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15534:123: error: ID "setup-hook-gdk-pixbuf" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11743:43: error: first occurrence of ID "setup-hook-gdk-pixbuf"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15544:105: error: ID "ghc" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11751:25: error: first occurrence of ID "ghc"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15551:116: error: ID "gnome-platform" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11759:36: error: first occurrence of ID "gnome-platform"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15559:119: error: ID "installshellfiles" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11814:39: error: first occurrence of ID "installshellfiles"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15612:118: error: ID "libiconv-libintl" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11848:38: error: first occurrence of ID "libiconv-libintl"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15624:120: error: ID "setup-hook-libxml2" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11719:40: error: first occurrence of ID "setup-hook-libxml2"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15633:107: error: ID "meson" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11880:27: error: first occurrence of ID "meson"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15641:49: error: ID "variables-controlling-meson" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11887:50: error: first occurrence of ID "variables-controlling-meson"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15643:34: error: ID "mesonflags" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11890:34: error: first occurrence of ID "mesonflags"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15649:38: error: ID "mesonbuildtype" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11898:38: error: first occurrence of ID "mesonbuildtype"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15657:41: error: ID "mesonautofeatures" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11906:41: error: first occurrence of ID "mesonautofeatures"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15665:37: error: ID "mesonwrapmode" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11914:37: error: first occurrence of ID "mesonwrapmode"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15674:45: error: ID "dontusemesonconfigure" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11922:45: error: first occurrence of ID "dontusemesonconfigure"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15682:107: error: ID "ninja" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11932:27: error: first occurrence of ID "ninja"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15693:117: error: ID "setup-hook-perl" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11679:37: error: first occurrence of ID "setup-hook-perl"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15703:123: error: ID "setup-hook-pkg-config" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11695:43: error: first occurrence of ID "setup-hook-pkg-config"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15831:119: error: ID "setup-hook-python" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11687:39: error: first occurrence of ID "setup-hook-python"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15839:106: error: ID "qt-4" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11735:26: error: first occurrence of ID "qt-4"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15845:107: error: ID "scons" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11956:27: error: first occurrence of ID "scons"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15853:116: error: ID "tetex-tex-live" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11727:36: error: first occurrence of ID "tetex-tex-live"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15861:107: error: ID "unzip" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11940:27: error: first occurrence of ID "unzip"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15869:119: error: ID "validatepkgconfig" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11856:39: error: first occurrence of ID "validatepkgconfig"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15878:109: error: ID "wafhook" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11948:29: error: first occurrence of ID "wafhook"
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:15889:113: error: ID "xcbuildhook" has already been defined
/private/tmp/nix-build-nixpkgs-manual.drv-0/source/manual-full.xml:11872:33: error: first occurrence of ID "xcbuildhook"
```

This is unrelated to this PR, I presume. @pennae can you confirm?
