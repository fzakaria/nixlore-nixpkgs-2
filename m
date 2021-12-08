From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osticket: add module
Date: Wed, 08 Dec 2021 12:44:32 +0000
Message-ID: <148959.rc764832395@nixpkgs.nixlore.dev>
In-Reply-To: <148959.patch.41de34e73cc2@nixpkgs.nixlore.dev>
References: <148959@nixpkgs.nixlore.dev> <148959.patch.41de34e73cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148959#discussion_r764832395
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/osticket/default.nix b/nixos/modules/services/misc/osticket/default.nix
> @@ -0,0 +1,282 @@
> [...]
> +
> +        # Provide php for patch-shebangs
> +        buildInputs = [ myPhp fakeGit ];
> +
> +        patchPhase = ''
> +          # Patch the location of the config file and the version
> +          sed -i -e "s|INCLUDE_DIR.'ost-config.php'|'${stateDir}/ost-config.php'|" -e "s|define('GIT_VERSION', '\\$git')|define('GIT_VERSION', '${version}')|" bootstrap.php
> +          sed -i "s|../include|${stateDir}|" setup/install.php

A nicer approach here is to leave the application looking at `include/ost-config.php`, but then create your own version of the file that consists of this:
```php
  <?php
    return require(getenv('OST_CONFIG'));
  ?>
```
Take a look at the [mediawiki](https://github.com/NixOS/nixpkgs/blob/0699530f08290f34c532beedd66046825d9756fa/pkgs/servers/web-apps/mediawiki/default.nix#L27) package.
