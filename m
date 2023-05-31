From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix sqlite logging
Date: Wed, 31 May 2023 13:27:20 +0000
Message-ID: <234814.rc1211718991@nixpkgs.nixlore.dev>
In-Reply-To: <234814.patch.a1cfd90e10d1@nixpkgs.nixlore.dev>
References: <234814@nixpkgs.nixlore.dev> <234814.patch.a1cfd90e10d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234814#discussion_r1211718991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/thelounge/default.nix b/pkgs/applications/networking/irc/thelounge/default.nix
> @@ -51,6 +66,13 @@ stdenv.mkDerivation (finalAttrs: {
>    preInstall = ''
>      rm -rf node_modules
>      yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive --production
> +    patchShebangs node_modules
> +
> +    # Build the sqlite3 package.
> +    npm_config_nodedir="${srcOnly nodejs}" npm_config_node_gyp="${buildPackages.nodejs}/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" npm rebuild --verbose --sqlite=${sqlite.dev}

not sure if it is worth to check somehow if those directories exist to avoid confusing errors in the future.
