From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] (r)discount: use deterministic mangling
Date: Tue, 18 Jan 2022 18:40:43 +0000
Message-ID: <155492.rc787047972@nixpkgs.nixlore.dev>
In-Reply-To: <155492.rc787037017@nixpkgs.nixlore.dev>
References: <155492@nixpkgs.nixlore.dev> <155492.rc787037017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155492#discussion_r787047972
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -135,6 +135,13 @@ in
>      hardeningDisable = [ "format" ];
>    };
>  
> +  rdiscount = attrs: {
> +    # Disable randomized mangling to make outputs reproducible
> +    dontBuild = false;
> +    buildInputs = [ discount ];

> Is it not possible to build the gem with the vendored version and debian-glitch enabled?

Sure, this works, although not by adding a flag only; requires a small patch, see #155363.

I thought it would be a good idea (and also a nixpkgs best practice?) to de-vendor the `discount` dependency to allow easy overriding which is properly propagated. I'm also fine with just patching the vendored source. Your call! 🙂
