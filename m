From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wxGTK30: remove occurrences in all-packages.nix
Date: Fri, 28 Oct 2022 19:58:52 +0000
Message-ID: <198185.rc1008411693@nixpkgs.nixlore.dev>
In-Reply-To: <198185.rc1007971215@nixpkgs.nixlore.dev>
References: <198185@nixpkgs.nixlore.dev> <198185.rc1007971215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198185#discussion_r1008411693
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxsqliteplus/default.nix b/pkgs/development/libraries/wxsqliteplus/default.nix
> @@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
>      sha256 = "0mgfq813pli56mar7pdxlhwjf5k10j196rs3jd0nc8b6dkzkzlnf";
>    };
>  
> +  postPatch = ''
> +    sed -i '/WX_CLEAR_ARRAY/s/$/;/' src/{createtable,sqlite3table}.cpp

It should be upstreamed.
