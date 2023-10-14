From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rss-bridge: 2022-06-14 -> 2023-09-24
Date: Sat, 14 Oct 2023 21:30:14 +0000
Message-ID: <257641.rc1359650341@nixpkgs.nixlore.dev>
In-Reply-To: <257641.patch.da3c4c24bcc2@nixpkgs.nixlore.dev>
References: <257641@nixpkgs.nixlore.dev> <257641.patch.da3c4c24bcc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257641#discussion_r1359650341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/rss-bridge/default.nix b/pkgs/servers/web-apps/rss-bridge/default.nix
> @@ -2,20 +2,22 @@
> [...]
> -      --replace "define('FILE_CONFIG', PATH_ROOT . 'config.ini.php');" "define('FILE_CONFIG', getenv('RSSBRIDGE_DATA') . '/config.ini.php');" \
> -      --replace "define('WHITELIST', PATH_ROOT . 'whitelist.txt');" "define('WHITELIST', getenv('RSSBRIDGE_DATA') . '/whitelist.txt');"
> +    substituteInPlace lib/RssBridge.php \
> +        --replace "__DIR__ . '/../config.ini.php'" "getenv('RSSBRIDGE_DATA') . '/config.ini.php'"
> +    substituteInPlace lib/bootstrap.php \
> +        --replace "const PATH_CACHE = __DIR__ . '/../cache/';" "define('PATH_CACHE', getenv('RSSBRIDGE_DATA') . '/cache/');"
> +    substituteInPlace lib/Configuration.php \
> +        --replace "__DIR__ . '/../whitelist.txt'" "getenv('RSSBRIDGE_DATA') . '/whitelist.txt'"

Can we use the patch from https://github.com/NixOS/nixpkgs/pull/223066/files instead?
