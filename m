From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Mon, 07 Feb 2022 22:28:24 +0000
Message-ID: <158098.rc801111862@nixpkgs.nixlore.dev>
In-Reply-To: <158098.rc800106136@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev> <158098.rc800106136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#discussion_r801111862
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

> I'm not comparing `composer` and Nix. Those are 2 completely different things for me, no discussion. What I meant is that, when I need `php-parallel-lint` in [a project](https://packagist.org/packages/drupol/php-conventions), I add it myself in `require-dev` and do not rely on the underlying OS to provide it for me. And I still believe that these packages does not have their place in Nix... but that's another subject.

Well sometimes you cannot add a project to `require-dev` (for example because of conflicting dependencies) or you do not want to do that (I regularly run `nix shell -f /home/jtojnar/Projects/nix-phps outputs.packages.x86_64-linux.php56 outputs.packages.x86_64-linux.php56.packages.php-parallel-lint -c php-parallel-lint src` when contributing to third party libraries.)

> "phars are better" - let me explain. composer, phpstan, psalm... are all providing PHARS that are built out of sources in Github Actions. Millions of people are relying on these phars already and there unlikely few chances that it would broke one day. Even the default `composer` [installer](https://getcomposer.org/download/) is using the phar version.

Well, you could say the same thing for binaries. Though it is true that this is a less of an issue here because PHP projects’ build process is less complex and there are no ABI boundaries.

> Another example, when PHP developers are requiring `phpstan/phpstan` in any projects, they are actually downloading the PHAR version of the project, not the PHP sources. This has the advantages of making sure that it works and there won't be any dependency conflicts. The phar version of PHPStan embed namespaced dependencies only required by PHPStan and does not interfere with the local project. The PHAR building is completely automatized on Github actions as well.

I am aware of that but that is still pretty rare for Packagist packages. And not without downsides either – particularly, it makes debugging issues with the tool hard.

> > As you noticed, there are two somewhat conflicting goals. Nix is source-based package manager and we prefer building packages from source where practical, since it allow us to fix various issues trivially (bugs that need patching, dependencies that need updating). But we also want to have the packages as close to upstream as possible to minimize the risk of weirdness. If we took the latter to conclusion, we would only use binary packages provided by upstream. But that would go against the first goal, which is IMO more important for a Linux distribution.
> 
> I understand. Then maybe in that case, we should provide 2 packages ?
> 
>     * `php-parallel-lint` would be the version compiled from sources
> 
>     * `php-parallel-lint-bin` would be the PHAR version.

Providing both versions is also a possibility but it brings costs of its own – now consumers will need to decide which version they want to use. So it IMO only makes sense when the two versions differ significantly (e.g. `firefox-bin` is more performant but `firefox` supports declarative customization).

> I'm all in favor of open-source but I have the feeling that we are redoing twice(or more) the job here and this is what I'm trying to avoid at all costs (_for many reasons that I would not expose here but mostly environmental_). If the vendor is providing the PHAR, automatically built on Github actions, we should use it. That's usually the default way of using such packages anyway.

Well, that is precisely what I am not sure about. The current Nixpkgs policy is to build stuff from source unless too inconvenient. I would say the primary reason most projects used PHARs from upstream instead of building them from scratch is that it is not easy to do without IFD. But we should strive to respect the policy when it is not a great PITA. Particularly, php-parallel lint has no other runtime dependencies than PHP itself.

The environmental impact will be almost certainly overshadowed by every other part of the build since building phar is mostly just a compression.
