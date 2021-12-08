From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osticket: add module
Date: Wed, 08 Dec 2021 12:46:43 +0000
Message-ID: <148959.rc764833952@nixpkgs.nixlore.dev>
In-Reply-To: <148959.patch.41de34e73cc2@nixpkgs.nixlore.dev>
References: <148959@nixpkgs.nixlore.dev> <148959.patch.41de34e73cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148959#discussion_r764833952
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/osticket/default.nix b/nixos/modules/services/misc/osticket/default.nix
> @@ -0,0 +1,282 @@
> [...]
> +        patchPhase = ''
> +          # Patch the location of the config file and the version
> +          sed -i -e "s|INCLUDE_DIR.'ost-config.php'|'${stateDir}/ost-config.php'|" -e "s|define('GIT_VERSION', '\\$git')|define('GIT_VERSION', '${version}')|" bootstrap.php
> +          sed -i "s|../include|${stateDir}|" setup/install.php
> +
> +          # Pre-populate the database settings for setup.
> +          # The password is not used but required.
> +          sed -i "s|'dbhost'=>'localhost'|'dbhost'=>'localhost','dbuser'=>'${user}','dbpass'=>'${user}','dbname'=>'${user}'|" setup/inc/install.inc.php

Does this imply that the user has to click through a web form to complete installation of this software?
