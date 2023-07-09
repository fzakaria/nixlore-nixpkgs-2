From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Sun, 09 Jul 2023 11:12:38 +0000
Message-ID: <217428.rc1257462238@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1257462238
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -212,24 +215,31 @@ rec {
> [...]
> +          then ["${pkgs.mmixware}/bin/mmix"]
>            else null;
> -      in {
> +      in rec {
>          emulatorAvailable = pkgs: (selectEmulator pkgs) != null;
>  
> -        emulator = pkgs:
> +        emulatorCommand = pkgs:

I dislike introducing yet another field here, how is this necessary?
