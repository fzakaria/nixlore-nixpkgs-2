From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: pass yarn caches as environment variables
Date: Thu, 13 Jul 2023 19:38:24 +0000
Message-ID: <193049.rc1262983506@nixpkgs.nixlore.dev>
In-Reply-To: <193049.patch.c298713de65b@nixpkgs.nixlore.dev>
References: <193049@nixpkgs.nixlore.dev> <193049.patch.c298713de65b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193049#discussion_r1262983506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/seshat/default.nix b/pkgs/applications/networking/instant-messengers/element/seshat/default.nix
> @@ -32,7 +32,7 @@ in rustPlatform.buildRustPackage rec {
>      chmod u+w . ./yarn.lock
>      export HOME=$PWD/tmp
>      mkdir -p $HOME
> -    yarn config --offline set yarn-offline-mirror ${yarnOfflineCache}
> +    yarn config --offline set yarn-offline-mirror $yarnOfflineCache
>      ${fixup_yarn_lock}/bin/fixup_yarn_lock yarn.lock
>      yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
>      patchShebangs node_modules/

We should add a meta section to this package
