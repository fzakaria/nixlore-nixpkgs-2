From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] (r)discount: use deterministic mangling
Date: Wed, 19 Jan 2022 13:27:14 +0000
Message-ID: <155492.rc787742616@nixpkgs.nixlore.dev>
In-Reply-To: <155492.rc787037017@nixpkgs.nixlore.dev>
References: <155492@nixpkgs.nixlore.dev> <155492.rc787037017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155492#discussion_r787742616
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

This was also my assessment.

On a different note, is there any way to run the tests for Ruby packages? As far as I can tell, this isn't common.
