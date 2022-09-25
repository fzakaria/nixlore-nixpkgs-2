From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tauon: 7.3.1 -> 7.4.1
Date: Sun, 25 Sep 2022 20:48:07 +0000
Message-ID: <189759.rc979458710@nixpkgs.nixlore.dev>
In-Reply-To: <189759.patch.95b219472566@nixpkgs.nixlore.dev>
References: <189759@nixpkgs.nixlore.dev> <189759.patch.95b219472566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189759#discussion_r979458710
X-GitHub-Login: SuperSandro2000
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

What is this? We should copy the source to include in out.

I think when I was checking this I looked at the python package with the same name. Re-using kissfft is the right thing to do but maybe we should drop this again.
