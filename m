From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktable: 4.0.0 -> 4.2.0 & lensfun: 0.3.95 -> 0.3.3
Date: Wed, 04 Jan 2023 17:35:27 +0000
Message-ID: <208961.rc1061731220@nixpkgs.nixlore.dev>
In-Reply-To: <208961.rc1061303660@nixpkgs.nixlore.dev>
References: <208961@nixpkgs.nixlore.dev> <208961.rc1061303660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208961#discussion_r1061731220
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lensfun/default.nix b/pkgs/development/libraries/lensfun/default.nix
> @@ -21,17 +21,20 @@ stdenv.mkDerivation {
> [...]
>    };
>  
>    # replace database with a more recent snapshot
>    prePatch = ''
> -    rm -R ./data/db
> -    cp -R ${lensfunDatabase}/data/db ./data
> +    rm -R data/db
> +    python3 ${lensfunDatabase}/tools/lensfun_convert_db_v2_to_v1.py $TMPDIR ${lensfunDatabase}/data/db

Yes, done.
