From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek: init at 1.3.1
Date: Sun, 09 Apr 2023 11:20:11 +0000
Message-ID: <225175.rc1161268696@nixpkgs.nixlore.dev>
In-Reply-To: <225175.rc1160968022@nixpkgs.nixlore.dev>
References: <225175@nixpkgs.nixlore.dev> <225175.rc1160968022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225175#discussion_r1161268696
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/sleek/default.nix b/pkgs/applications/office/sleek/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    substituteInPlace src/scss/style.scss --replace '../../node_modules' $node_modules
> +    substituteInPlace package.json --replace 'yarn' 'yarn --offline'
> +
> +    export HOME=$(mktemp -d)
> +
> +    mkdir -p $HOME/.cache/{electron,electron-builder/fpm/fpm-1.9.3-2.3.1-linux-x86_64}
> +    ln -s ${electron} $HOME/.cache/electron/electron-v18.3.7-linux-x64.zip
> +    ln -s ${fpm}/bin/fpm $HOME/.cache/electron-builder/fpm/fpm-1.9.3-2.3.1-linux-x86_64/fpm

This is not needed anymore with nixpkgs electron.
