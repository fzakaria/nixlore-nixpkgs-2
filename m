From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tauon: 7.3.1 -> 7.4.1
Date: Sun, 25 Sep 2022 21:30:23 +0000
Message-ID: <189759.rc979463525@nixpkgs.nixlore.dev>
In-Reply-To: <189759.rc979458710@nixpkgs.nixlore.dev>
References: <189759@nixpkgs.nixlore.dev> <189759.rc979458710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189759#discussion_r979463525
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miniaudio/default.nix b/pkgs/development/libraries/miniaudio/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "miniaudio";
> +    rev = "4d813cfe23c28db165cce6785419fee9d2399766";
> +    sha256 = "sha256-efZLZTmkLtvcysd25olDE/QqunU5YTYwSVmUZXPKGIY=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    touch $out/SRC_ONLY_DERIVATION

That was just to make nix erroring due to the derivation producing no output.

Hmm the pyminiaudio package *does* have a copy of miniaudio.h that we could borrow... but I don't know how reliable that is.
