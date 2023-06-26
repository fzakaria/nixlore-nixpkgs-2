From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 26 Jun 2023 19:50:36 +0000
Message-ID: <217428.rc1242687233@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1242687233
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -191,24 +194,33 @@ rec {
> [...]
> +          then ["${pkgs.mmixware}/bin/mmix"]
>            else null;
> -      in {
> +      in rec {
>          emulatorAvailable = pkgs: (selectEmulator pkgs) != null;
>  
> -        emulator = pkgs:
> +        emulatorNeeded = pkgs:

Unused and there's already canExecute
