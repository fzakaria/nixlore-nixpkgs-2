From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek: init at 1.3.1
Date: Fri, 07 Apr 2023 21:14:14 +0000
Message-ID: <225175.rc1160968022@nixpkgs.nixlore.dev>
In-Reply-To: <225175.patch.afa0befcdc80@nixpkgs.nixlore.dev>
References: <225175@nixpkgs.nixlore.dev> <225175.patch.afa0befcdc80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225175#discussion_r1160968022
X-GitHub-Login: SuperSandro2000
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

Can we easily get those version numbers or use wildcards to make updates easier?
