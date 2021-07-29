From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rott: init at 1.1.2
Date: Thu, 29 Jul 2021 11:49:58 +0000
Message-ID: <131864.rc679078876@nixpkgs.nixlore.dev>
In-Reply-To: <131864.rc678923204@nixpkgs.nixlore.dev>
References: <131864@nixpkgs.nixlore.dev> <131864.rc678923204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131864#discussion_r679078876
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29471,6 +29471,12 @@ in
>  
>    rocksndiamonds = callPackage ../games/rocksndiamonds { };
>  
> +  rott = callPackage ../games/rott { };
> +
> +  rott-shareware = callPackage ../games/rott {
> +    buildShareware = true;
> +  };

I've manually scanned the `all-packages.nix` file and it seems that we're using both strategies, but the `override` strategy seems to be far more common.  For example, `logstash` is still a package that uses a function invocation to compose variants rather than overrides.

Not sure, how this strategy came to be and if there's another reason that I may have missed. Maybe overlays require them?

I'm of course willing to change this to an override, since that's more common, although I still think a different function invocation is better.

Not sure if @edolstra has an opinion about this with regards to memory usage.
