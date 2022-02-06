From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Sun, 06 Feb 2022 00:26:53 +0000
Message-ID: <158098.rc800110566@nixpkgs.nixlore.dev>
In-Reply-To: <158098.rc800106136@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev> <158098.rc800106136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#discussion_r800110566
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/php-parallel-lint/default.nix b/pkgs/development/php-packages/php-parallel-lint/default.nix
> @@ -1,40 +1,31 @@
> [...]
> -  ];
> +  dontUnpack = true;
>  
> -  buildPhase = ''
> -    composer dump-autoload
> -    box build
> -  '';
> +  nativeBuildInputs = [ makeWrapper ];

> First, I don't think that these PHP projects should be packaged in Nix. I was surprised to see that they were available at first. Why? They are available through `composer` and as a `phar`.

- Nix has much better ergonomics than composer:
  - there is no `nix-shell` equivalent
  - depending on who you ask, you are supposed to install projects that you do not want to or cannot (e.g. due to conflicting dependencies) install into your project using `composer create-project` or `composer global require`, which are both broken.
- phars are better but how are you supposed to use them?
  - downloading manually makes updating cumbersome
  - what is even [phive](https://phar.io/)?
  - Nix is the least bad package manager there is so we might as well use it
 
> Second, let's say that we decide to bundle this package in Nix, then I don't think it's up to us to build it. There is a phar provided by the vendor, we should use it.

As you noticed, there are two somewhat conflicting goals. Nix is source-based package manager and we prefer building packages from source where practical, since it allow us to fix various issues trivially (bugs that need patching, dependencies that need updating). But we also want to have the packages as close to upstream as possible to minimize the risk of weirdness. If we took the latter to conclusion, we would only use binary packages provided by upstream. But that would go against the first goal, which is IMO more important for a Linux distribution.

> Third, the issue you're mentioning is in your project, not in Nix, so, maybe we should mitigate and fix the issue you had in your package.

Yes, in the end it turned out that it was issue in our PHP packaging but workaround would still require rebuilding the phar ourselves. Issues that require patching the source or tweaking the build process are bread and butter of package maintainer. 

> Last but not least, in order to unify and simplify things, it's always nice to have the same building procedure for all projects. Then, if we decide to build this PHP project, then we should also decide to do it for all the others that are in nixpkgs (phpstan, psalm, etc etc).

Yes unification is a nice thing to strive for but different packages have different maintainers and it is not really fair to expect a person who wants to have a package available to also normalize all other packages they might not even use.

> Anyway. I'm in this community since not so long ago so my voice would not weight in the balance, but this is what I think as a PHP developer.

I think fresh perspective is always useful since we might accustomed to the status quo without realizing that it is suboptimal. But it is also important to realize that each custom usually has a reason behind it.
