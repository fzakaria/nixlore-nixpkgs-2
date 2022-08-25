From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker-miners: add darwin support
Date: Thu, 25 Aug 2022 17:37:08 +0000
Message-ID: <185453.rc955249404@nixpkgs.nixlore.dev>
In-Reply-To: <185453.rc955138022@nixpkgs.nixlore.dev>
References: <185453@nixpkgs.nixlore.dev> <185453.rc955138022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185453#discussion_r955249404
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/totem-pl-parser/default.nix b/pkgs/development/libraries/totem-pl-parser/default.nix
> @@ -25,11 +25,16 @@ stdenv.mkDerivation rec {
>      "-Dintrospection=false"
>    ];
>  
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    # Upstream MR: https://gitlab.gnome.org/GNOME/totem-pl-parser/-/merge_requests/46
> +    sed -i "s/,--version-script,.*$/'/" plparse/meson.build
> +  '';

Done.
