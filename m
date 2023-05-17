From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] php: add new builder with composer plugin
Date: Wed, 17 May 2023 21:26:40 +0000
Message-ID: <232450.rc1197068625@nixpkgs.nixlore.dev>
In-Reply-To: <232450.patch.78e0df7a751c@nixpkgs.nixlore.dev>
References: <232450@nixpkgs.nixlore.dev> <232450.patch.78e0df7a751c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232450#discussion_r1197068625
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/hooks/composer-install-hook.sh b/pkgs/build-support/php/hooks/composer-install-hook.sh
> @@ -0,0 +1,72 @@
> [...]
> +
> +composerInstallConfigureHook() {
> +    echo "Executing composerInstallConfigureHook"
> +
> +    cp -ar ${composerVendorCache}/repo .
> +    cp -ar ${composerVendorCache}/composer.lock .
> +    composer config repo.packagist false
> +    composer config repo.local '{"type": "composer", "url": "file:///build/source/repo"}'

Probably safer to use `$PWD/repo`. The name of the source directory will depend on what is passed to `src`.
