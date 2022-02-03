From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: filter default.nix from src
Date: Thu, 03 Feb 2022 03:21:15 +0000
Message-ID: <157760.rc798183704@nixpkgs.nixlore.dev>
In-Reply-To: <157760.rc798081149@nixpkgs.nixlore.dev>
References: <157760@nixpkgs.nixlore.dev> <157760.rc798081149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157760#discussion_r798183704
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv/default.nix b/pkgs/build-support/build-fhs-userenv/chrootenv/default.nix
> @@ -2,7 +2,8 @@
>  
>  stdenv.mkDerivation {
>    name = "chrootenv";
> -  src = ./.;
> +  src = builtins.filterSource
> +      (path: _: builtins.baseNameOf path != "default.nix") ./.;

that's probably cleaner + simpler.. updated
