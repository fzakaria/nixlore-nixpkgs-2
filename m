From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crispy-doom: fixed CVE-2020-14983
Date: Sat, 04 Jul 2020 06:06:18 +0000
Message-ID: <92236.rc449743812@nixpkgs.nixlore.dev>
In-Reply-To: <92236.patch.2d24b8b18796@nixpkgs.nixlore.dev>
References: <92236@nixpkgs.nixlore.dev> <92236.patch.2d24b8b18796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92236#discussion_r449743812
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crispy-doom/default.nix b/pkgs/games/crispy-doom/default.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1b6gn0dysv631jynh769whww9xcss1gms78sz3nrn855q1dsvcb4";
>    };
>  
> +  patches = [ ./CVE-2020-14983.patch ];

`fetchpatch` the upstream commits:

https://github.com/chocolate-doom/chocolate-doom/commit/f1a8d991aa8a14afcb605cf2f65cd15fda204c56.diff
https://github.com/chocolate-doom/chocolate-doom/commit/54fb12eeaa7d527defbe65e7e00e37d5feb7c597.diff

And add a comment to the first patch that it fixes CVE-2020-14983. This makes it easy to see where the patches come from.
