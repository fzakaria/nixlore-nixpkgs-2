From: "scubed2" <scubed2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: switch to fetchFromGitHub
Date: Mon, 03 Jan 2022 01:19:24 +0000
Message-ID: <153282.rc777272089@nixpkgs.nixlore.dev>
In-Reply-To: <153282.patch.d702c7ab8dbe@nixpkgs.nixlore.dev>
References: <153282@nixpkgs.nixlore.dev> <153282.patch.d702c7ab8dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153282#discussion_r777272089
X-GitHub-Login: scubed2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nxengine-evo/default.nix b/pkgs/games/nxengine-evo/default.nix
> @@ -10,9 +11,11 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/nxengine/nxengine-evo/archive/v${version}.tar.gz";
> -    sha256 = "1xir74l0vrzrpyl7sfqfxp083dakbix26hd0arwf2y57w1mbjas8";
> +  src = fetchFromGitHub {
> +    owner = "nxengine";
> +    repo = "nxengine-evo";
> +    rev = "v${version}";
> +    sha256 = "sha256-krK2b1E5JUMxRoEWmb3HZMNSIHfUUGXSpyb4/Zdp+5A=";

Why does the hash change?

```
nix-hash --type sha256 --to-base16 1xir74l0vrzrpyl7sfqfxp083dakbix26hd0arwf2y57w1mbjas8
482bb96ae0a778e17856a041237a5c53b581c0ed0e3b7da8bff9e70d283939f6

nix-hash --type sha256 --to-base16 sha256-krK2b1E5JUMxRoEWmb3HZMNSIHfUUGXSpyb4/Zdp+5A=
92b2b66f513925433146811699bdc764c3522077d45065d2a726f8fd9769fb90
```
