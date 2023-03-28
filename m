From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 28 Mar 2023 21:42:40 +0000
Message-ID: <209870.rc1151179682@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1148652029@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1148652029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1151179682
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -34,6 +34,13 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  postPatch =
> +    # flaky/nondeterministic tests; see https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1474492037
> +    if stdenv.buildPlatform.isAarch64 then ''
> +      rm tests/scripts/test063-delta-multiprovider
> +      rm tests/scripts/test069-delta-multiprovider-starttls
> +    '' else null;

Thanks, I will drop the last two commits before merging.

https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1487625275
