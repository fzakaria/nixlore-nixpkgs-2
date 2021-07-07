From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm: support cross-compilation by setting proper CC
Date: Wed, 07 Jul 2021 20:54:04 +0000
Message-ID: <129577.rc665699252@nixpkgs.nixlore.dev>
In-Reply-To: <129577.rc665696333@nixpkgs.nixlore.dev>
References: <129577@nixpkgs.nixlore.dev> <129577.rc665696333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129577#discussion_r665699252
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwm/default.nix b/pkgs/applications/window-managers/dwm/default.nix
> @@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
>          if lib.isDerivation conf || builtins.isPath conf
>          then conf else writeText "config.def.h" conf;
>      in
> +    ''
> +      substituteInPlace config.mk \
> +        --replace "CC = cc" "CC = ${stdenv.cc.targetPrefix}cc"
> +    '' +
>      lib.optionalString (conf != null) "cp ${configFile} config.def.h";

Oops, yes, that's better :). Thanks.
