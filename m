From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix sqlite logging
Date: Wed, 31 May 2023 13:28:10 +0000
Message-ID: <234814.rc1211720085@nixpkgs.nixlore.dev>
In-Reply-To: <234814.rc1211718991@nixpkgs.nixlore.dev>
References: <234814@nixpkgs.nixlore.dev> <234814.rc1211718991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234814#discussion_r1211720085
X-GitHub-Login: winterqt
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

If they don't exist, then other packages will also fail to build -- I don't see an issue with it really.
