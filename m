From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Sun, 06 Feb 2022 10:34:44 +0000
Message-ID: <158098.rc800159660@nixpkgs.nixlore.dev>
In-Reply-To: <158098.rc800106136@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev> <158098.rc800106136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#discussion_r800159660
X-GitHub-Login: drupol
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

>     * Nix has much better ergonomics than composer:
>       
>       * there is no `nix-shell` equivalent
>       * depending on who you ask, you are supposed to install projects that you do not want to or cannot (e.g. due to conflicting dependencies) install into your project using `composer create-project` or `composer global require`, which are both broken.
> 
>     * phars are better but how are you supposed to use them?
>       
>       * downloading manually makes updating cumbersome
>       * what is even [phive](https://phar.io/)?
>       * Nix is the least bad package manager there is so we might as well use it

I'm not comparing `composer` and Nix. Those are 2 completely different things for me, no discussion.
What I meant is that, when I need `php-parallel-lint` in [a project](https://packagist.org/packages/drupol/php-conventions), I add it myself in `require-dev` and do not rely on the underlying OS to provide it for me. And I still believe that these packages does not have their place in Nix... but that's another subject.

"phars are better" - let me explain.
composer, phpstan, psalm... are all providing PHARS that are built out of sources in Github Actions.
Millions of people are relying on these phars already and there unlikely few chances that it would broke one day.
Even the default `composer` [installer](https://getcomposer.org/download/) is using the phar version.

Another example, when PHP developers are requiring `phpstan/phpstan` in any projects, they are actually downloading the PHAR version of the project, not the PHP sources. This has the advantages of making sure that it works and there won't be any dependency conflicts. The phar version of PHPStan embed namespaced dependencies only required by PHPStan and does not interfere with the local project. The PHAR building is completely automatized on Github actions as well.

> As you noticed, there are two somewhat conflicting goals. Nix is source-based package manager and we prefer building packages from source where practical, since it allow us to fix various issues trivially (bugs that need patching, dependencies that need updating). But we also want to have the packages as close to upstream as possible to minimize the risk of weirdness. If we took the latter to conclusion, we would only use binary packages provided by upstream. But that would go against the first goal, which is IMO more important for a Linux distribution.

I understand. Then maybe in that case, we should provide 2 packages ?
* `php-parallel-lint` would be the version compiled from sources
* `php-parallel-lint-bin` would be the PHAR version.

I'm all in favor of open-source but I have the feeling that we are redoing twice(or more) the job here and this is what I'm trying to avoid at all costs (_for many reasons that I would not expose here but mostly environmental_). If the vendor is providing the PHAR, automatically built on Github actions, we should use it. That's usually the default way of using such packages anyway.

> Yes unification is a nice thing to strive for but different packages have different maintainers and it is not really fair to expect a person who wants to have a package available to also normalize all other packages they might not even use.

About `php-parallel-lint`, I think it worth to mention that I'm updating this package from version 1.0.0 (2018) to version 1.3.1 (2021) and things has changed a lot. Maybe we should try to use the PHAR for the time being so it's aligned with the rest of phar packages in use, and see how it behaves? Let's give it a try and as soon as there is an issue, I'll be the first to submit the PR to built this out of the source.

> I think fresh perspective is always useful since we might accustomed to the status quo without realizing that it is suboptimal. But it is also important to realize that each custom usually has a reason behind it.

Thanks, I was a bit afraid that this message was misunderstood, and I'm happy to see that it is a constructive discussion in the end, let's keep it like that.
