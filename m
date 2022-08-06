From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker-miners: add darwin support
Date: Sat, 06 Aug 2022 21:01:30 +0000
Message-ID: <185453.rc939575078@nixpkgs.nixlore.dev>
In-Reply-To: <185453.rc939572408@nixpkgs.nixlore.dev>
References: <185453@nixpkgs.nixlore.dev> <185453.rc939572408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185453#discussion_r939575078
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/totem-pl-parser/default.nix b/pkgs/development/libraries/totem-pl-parser/default.nix
> @@ -25,11 +25,15 @@ stdenv.mkDerivation rec {
>      "-Dintrospection=false"
>    ];
>  
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    sed -i "s/,--version-script,.*$/'/" plparse/meson.build

Indeed, but since the upstream PR is not rebased, we can't simply do a fetchpatch. And the version-script sed hack is already in 6 packages in nixpkgs, so I think it should be OK to do that.
