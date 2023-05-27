From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Sat, 27 May 2023 17:29:48 +0000
Message-ID: <160802.rc1208073679@nixpkgs.nixlore.dev>
In-Reply-To: <160802.patch.1a958457d053@nixpkgs.nixlore.dev>
References: <160802@nixpkgs.nixlore.dev> <160802.patch.1a958457d053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802#discussion_r1208073679
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -213,6 +213,10 @@ rec {
>            then selectEmulator pkgs
>            else throw "Don't know how to run ${final.config} executables.";
>  
> +        staticEmulator = pkgs:
> +          if builtins.elem final.system pkgs.qemu-user-static.passthru.qemuUserPlatforms then

Is there any reason to check and return null, rather than just always returning qemu-user-static and letting the meta checks produce an error if its an unsupported platform?
