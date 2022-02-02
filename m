From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: filter default.nix from src
Date: Wed, 02 Feb 2022 22:54:43 +0000
Message-ID: <157760.rc798081149@nixpkgs.nixlore.dev>
In-Reply-To: <157760.patch.82cea07759c3@nixpkgs.nixlore.dev>
References: <157760@nixpkgs.nixlore.dev> <157760.patch.82cea07759c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157760#discussion_r798081149
X-GitHub-Login: kamadorueda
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

there is another alternative, and is moving [chrootenv.c](https://github.com/NixOS/nixpkgs/blob/88933c7a0f549bfc9eefe64279c193e43a395eeb/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c) and [meson.build](https://github.com/NixOS/nixpkgs/blob/88933c7a0f549bfc9eefe64279c193e43a395eeb/pkgs/build-support/build-fhs-userenv/chrootenv/meson.build) to a folder, and then doing `src = ./folder`
