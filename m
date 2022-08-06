From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker-miners: add darwin support
Date: Sat, 06 Aug 2022 21:08:56 +0000
Message-ID: <185453.rc939575627@nixpkgs.nixlore.dev>
In-Reply-To: <185453.rc939572408@nixpkgs.nixlore.dev>
References: <185453@nixpkgs.nixlore.dev> <185453.rc939572408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185453#discussion_r939575627
X-GitHub-Login: jtojnar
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

I think this is fine but we should add a link to the MR so that we can check if it is merged when updating.
