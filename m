From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] php.buildComposerProject: warn about outdated vendorHash
Date: Wed, 04 Oct 2023 13:01:53 +0000
Message-ID: <258985.rc1345761159@nixpkgs.nixlore.dev>
In-Reply-To: <258985.rc1345759482@nixpkgs.nixlore.dev>
References: <258985@nixpkgs.nixlore.dev> <258985.rc1345759482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258985#discussion_r1345761159
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/hooks/composer-install-hook.sh b/pkgs/build-support/php/hooks/composer-install-hook.sh
> @@ -22,12 +22,34 @@ composerInstallConfigureHook() {
> [...]
> +            update
> +
> +        mkdir -p $out
> +        cp composer.lock $out/
> +
> +        echo
> +        echo 'No composer.lock file found, consider adding one to your repository to ensure reproducible builds.'
> +        echo 'In the meantime, a composer.lock file has been generated for you in $out/composer.lock'

No, it's exiting properly under it :) It's just proposing a `composer.lock` file for the maintainer, nothing else. It will still fail.
