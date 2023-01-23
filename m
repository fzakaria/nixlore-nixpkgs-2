From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Added packages n98-magerun and n98-magerun2
Date: Mon, 23 Jan 2023 12:02:07 +0000
Message-ID: <212249.c1400229792@nixpkgs.nixlore.dev>
In-Reply-To: <212249@nixpkgs.nixlore.dev>
References: <212249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212249#issuecomment-1400229792
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Thanks for improving the PHP ecosystem on Nix !

I've got some questions and suggestions:

1. Can you explain why 2 versions are required? Usually we try to commit the latest stable version of a project. Are these two, different projects?
2. I would suggest to use [the Github repository](https://github.com/netz98/n98-magerun2) and build the phar from the source ([check how php-parallel-lint is done](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/php-packages/php-parallel-lint/default.nix)). Or you could ask the maintainer of the Github repository to add the phar asset to each release, it could even be automatically done with Github action. The benefit of using Github repository in the `src` attribute, is that there is a robot([r-ryantm](https://github.com/r-ryantm)) watching the `nixpkgs` repo and create pull request as soon as an update of a package is published. This removes the burden of manually creating a pull request as soon as an update is published. 
3. I think you can safely remove @offline from the maintainers
4. The commit history needs to be rewritten. 1 commit per new package
5. There is no need to include these packages in `php-packages` namespace. One single version is enough in `misc/tools` for example, see `drush` for example (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/drush/default.nix)
