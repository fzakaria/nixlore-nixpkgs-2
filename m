From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 26 Mar 2023 21:38:58 +0000
Message-ID: <209870.rc1148652029@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1148652029
X-GitHub-Login: SuperSandro2000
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

Since we got some lib.optionalString treewides changes in recently, we should probably not straight away create a new candidate which might trigger a stdenv rebuild.
