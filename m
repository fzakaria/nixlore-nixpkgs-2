From: "adkabo" <adkabo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmdstan: bump to 2.25.0
Date: Sat, 09 Jan 2021 18:51:27 +0000
Message-ID: <108843.rc554459625@nixpkgs.nixlore.dev>
In-Reply-To: <108843.rc554444794@nixpkgs.nixlore.dev>
References: <108843@nixpkgs.nixlore.dev> <108843.rc554444794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108843#discussion_r554459625
X-GitHub-Login: adkabo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cmdstan/default.nix b/pkgs/development/compilers/cmdstan/default.nix
> @@ -1,16 +1,30 @@
> [...]
> +  # Copied from https://github.com/NixOS/nixpkgs/commit/f5c568446a12dbf58836925c5487e5cdad1fa578
> +  preFixup = ''rm -rf "$(pwd)" && mkdir "$(pwd)" '';
> +
> +  patchPhase = ''
> +    substituteInPlace stan/lib/stan_math/make/libraries --replace "/usr/bin/env bash" ${bash}/bin/bash
> +
> +    patchShebangs .
> +      '';

I can't find any documentation on `postPhase`. Is that a typo?
