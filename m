From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rott: init at 1.1.2
Date: Thu, 29 Jul 2021 08:34:04 +0000
Message-ID: <131864.rc678942679@nixpkgs.nixlore.dev>
In-Reply-To: <131864.rc678923204@nixpkgs.nixlore.dev>
References: <131864@nixpkgs.nixlore.dev> <131864.rc678923204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131864#discussion_r678942679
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

is this really better/clearer? I personally see overrides as "necessary evil". I  also use them sometimes, and in some cases it's unavoidable because there's no better way, but in the top-level expression I think it's a different story.

I believe that the convention that we follow in Nixpkgs is that every package declares a function, in which the function header specifies the dependencies and other parameters that allow you to compose multiple variants of a package.

In the top-level expression we basically invoke these functions with the right parameters. In more than 95% of the cases, there's only one single variant. As a result, a simple invocation to `callPackage {}` suffices that auto composes it.

However, if we want to compose different variants, I believe the practice should be to simply call the function with different parameters, rather than taking another composition and then overriding it.

Furthermore, if I'm not mistaken, according to @edolstra overrides are also bad because they cause memory leaks. So that's another reason to avoid them if we can, and this particular situation I believe we can.

So IMO my variant that just composes a package with difference parameters should be better.

I'm not entirely sure if we have agreed by the community to always compose variants by overriding. If this breaks the established conventions, then I'll happly change it, but personally I believe we shouldn't use an override here.

What do you think?
