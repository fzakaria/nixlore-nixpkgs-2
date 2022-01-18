From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] (r)discount: use deterministic mangling
Date: Tue, 18 Jan 2022 18:21:29 +0000
Message-ID: <155492.rc787034113@nixpkgs.nixlore.dev>
In-Reply-To: <155492.patch.c859908cd68d@nixpkgs.nixlore.dev>
References: <155492@nixpkgs.nixlore.dev> <155492.patch.c859908cd68d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155492#discussion_r787034113
X-GitHub-Login: zimbatm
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
> +    patches = [ ./rdiscount-use-nixpkgs-libmarkdown.patch ];

Is this patch coming from Debian? If yes, adding a link to the source would be nice.
