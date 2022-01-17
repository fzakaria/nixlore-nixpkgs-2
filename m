From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronn: make manpages reproducible
Date: Mon, 17 Jan 2022 16:58:26 +0000
Message-ID: <155363.rc786174894@nixpkgs.nixlore.dev>
In-Reply-To: <155363.patch.0df6b5ecb817@nixpkgs.nixlore.dev>
References: <155363@nixpkgs.nixlore.dev> <155363.patch.0df6b5ecb817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155363#discussion_r786174894
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ronn/gemset.nix b/pkgs/development/tools/ronn/gemset.nix
> @@ -22,6 +22,11 @@
>        type = "gem";
>      };
>      version = "2.2.0.1";
> +    # Disable randomized mangling to make ronn's outputs reproducible
> +    dontBuild = false;
> +    postPatch = ''
> +      substituteInPlace ext/generate.c --replace '#if DEBIAN_GLITCH' '#if 1'
> +    '';

I'm not sure this is the appropriate way to do it. I don't have any prior experience packaging Ruby gems. However, `buildFlags = [ "-DDEBIAN_GLITCH=1" ]` didn't do the job. Apparently, the flags are not properly propagated to the C code.
