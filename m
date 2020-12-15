From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-color-emoji: init at unstable-2020-04-13
Date: Tue, 15 Dec 2020 16:06:47 +0000
Message-ID: <94125.rc543476702@nixpkgs.nixlore.dev>
In-Reply-To: <94125.rc475267326@nixpkgs.nixlore.dev>
References: <94125@nixpkgs.nixlore.dev> <94125.rc475267326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94125#discussion_r543476702
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/apple-color-emoji/default.nix b/pkgs/data/fonts/apple-color-emoji/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dontConfigure = true;
> +
> +  nativeBuildInputs = [ python zopfli pngquant imagemagick which ];
> +
> +  enableParallelBuilding = true;
> +
> +  patchPhase = ''
> +    substituteInPlace Makefile --replace 'HOME/.local/' 'out/'

I think the issue is that the toolchain relies on outdated versions of fonttools and nototools. The versions we ship in nixpkgs don't even support python 2 anymore which apple-emoji-linux seems to require.

What we could try is to reuse the noto-fonts-emoji toolchain to build apple-color-emoji, similarly to how twitter-color-emoji works in nixpkgs.
