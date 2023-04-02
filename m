From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss-bridge: 2022-06-14 -> 2023-03-22
Date: Sun, 02 Apr 2023 04:54:09 +0000
Message-ID: <223066.r1368019388@nixpkgs.nixlore.dev>
In-Reply-To: <223066@nixpkgs.nixlore.dev>
References: <223066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223066#pullrequestreview-1368019388
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In fact because the location of  var declarations has changed the substitutes no longer work.
I had to adjust it this way to properly load the whitelist and config: 

``` 
substituteInPlace lib/RssBridge.php \
   --replace "__DIR__ . '/../config.ini.php'" "getenv('RSSBRIDGE_DATA') . '/config.ini.php'" \
substituteInPlace lib/bootstrap.php \
   --replace "const PATH_CACHE = __DIR__ . '/../cache/';" "define('PATH_CACHE', getenv('RSSBRIDGE_DATA') . '/cache/');" \
   --replace "const WHITELIST = __DIR__ . '/../whitelist.txt';" "define('WHITELIST', getenv('RSSBRIDGE_DATA') . '/whitelist.txt');"

```

Its probably better to use a patch since that fails when it can no longer be applied.
