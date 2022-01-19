From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] (r)discount: use deterministic mangling
Date: Wed, 19 Jan 2022 13:23:12 +0000
Message-ID: <155492.rc787738980@nixpkgs.nixlore.dev>
In-Reply-To: <155492.rc787037017@nixpkgs.nixlore.dev>
References: <155492@nixpkgs.nixlore.dev> <155492.rc787037017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155492#discussion_r787738980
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

I had a closer look and the discount library isn't changing a lot so it seems safe to un-vendor it. Also, the vendored library apparently has a CVE against it. https://github.com/davidfstr/rdiscount/issues/148
