From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 10 Jul 2023 16:32:04 +0000
Message-ID: <217428.rc1258571249@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1257462238@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1257462238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1258571249
X-GitHub-Login: AtnNn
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

The CMake variable `CMAKE_CROSSCOMPILING_EMULATOR` requires a semicolon-delimited command.
