From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsmartcontrol: 1.1.3 -> 1.1.4
Date: Tue, 17 Jan 2023 00:12:02 +0000
Message-ID: <208739.rc1071640900@nixpkgs.nixlore.dev>
In-Reply-To: <208739.rc1071298804@nixpkgs.nixlore.dev>
References: <208739@nixpkgs.nixlore.dev> <208739.rc1071298804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208739#discussion_r1071640900
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gsmartcontrol/default.nix b/pkgs/tools/misc/gsmartcontrol/default.nix
> @@ -1,18 +1,22 @@
> [...]
> -  version="1.1.3";
> +  version="1.1.4";
>    pname = "gsmartcontrol";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/gsmartcontrol/gsmartcontrol-${version}.tar.bz2";
> -    sha256 = "1a8j7dkml9zvgpk83xcdajfz7g6mmpmm5k86dl5sjc24zb7n4kxn";
> +    url = "https://github.com/ashaduri/gsmartcontrol/releases/download/v${version}/gsmartcontrol-${version}.tar.bz2";

This package uses autoreconfHook and hence requires *.in template files for build. tar.bz2 archive [contains](https://github.com/ashaduri/gsmartcontrol/releases/tag/v1.1.4) these files, while tar.gz doesn't contain them. I guess we could rewrite our package to use plain makefiles, but it would require additional effort. Since I'm not a maintainer of this package and just want to submit the fix I've made for myself upstream, I could add a TODO comment to encourage future nixers to try and rewrite this package definition next time we do an update.
