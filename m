From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: build pgtk variant with full image support
Date: Sun, 20 Nov 2022 14:51:33 +0000
Message-ID: <201182.rc1027302916@nixpkgs.nixlore.dev>
In-Reply-To: <201182.patch.b42d97f572ed@nixpkgs.nixlore.dev>
References: <201182@nixpkgs.nixlore.dev> <201182.patch.b42d97f572ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201182#discussion_r1027302916
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -172,26 +174,26 @@ let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation
> [...]
> +    "--with-gnutls=yes"
> +  ]
> +  ++ lib.optional withXwidgets "--with-xwidgets"
> +  ++ lib.optional nativeComp "--with-native-compilation"
> +  ++ lib.optional withImageMagick "--with-imagemagick"
> +  ++ lib.optional withPgtk "--with-pgtk"
> +  ++ lib.optional withXinput2 "--with-xinput2"
> +  ++ lib.optional (!withToolkitScrollBars) "--without-toolkit-scroll-bars"

Please drop these unrelated formatting changes.
