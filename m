From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: don't reference build bash & disallowedReferences nativeBuildInputs & cross to passthru.tests
Date: Fri, 17 Feb 2023 14:02:22 +0000
Message-ID: <214207.rc1109853317@nixpkgs.nixlore.dev>
In-Reply-To: <214207.patch.1db242213092@nixpkgs.nixlore.dev>
References: <214207@nixpkgs.nixlore.dev> <214207.patch.1db242213092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214207#discussion_r1109853317
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -695,6 +699,10 @@ stdenv.mkDerivation {
>      mv $out/dont-strip-me $out/lib/systemd/boot/efi
>    '';
>  
> +  disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform)
> +    # 'or p' is for manually specified buildPackages as they dont have __spliced
> +    (builtins.map (p: p.__spliced.buildHost or p) finalAttrs.nativeBuildInputs);

A bit odd we have to interact with `__spliced` directly here, but ugh, fair enough. Thanks for fixing!
