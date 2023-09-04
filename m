From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 04 Sep 2023 00:41:57 +0000
Message-ID: <119132.rc1314346140@nixpkgs.nixlore.dev>
In-Reply-To: <119132.patch.2ce391005000@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.patch.2ce391005000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r1314346140
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -45,6 +47,14 @@ let
>        runHook preConfigure
>  
>        ${./mix-configure-hook.sh}
> +      ${if isNull appConfigPath then "" else

just a nit, let's use optionalString here if possible.
