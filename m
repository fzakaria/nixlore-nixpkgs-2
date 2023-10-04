From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] php.buildComposerProject: warn about outdated vendorHash
Date: Wed, 04 Oct 2023 13:00:45 +0000
Message-ID: <258985.rc1345759482@nixpkgs.nixlore.dev>
In-Reply-To: <258985.patch.8b03b46cc8b9@nixpkgs.nixlore.dev>
References: <258985@nixpkgs.nixlore.dev> <258985.patch.8b03b46cc8b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258985#discussion_r1345759482
X-GitHub-Login: yu-re-ka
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

Please don't do this. this means all broken packages will go unnoticed, as can be seen in https://github.com/NixOS/nixpkgs/pull/255176#issuecomment-1746785204
