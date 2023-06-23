From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonEmulatorHook: fix canExecute safety assertion
Date: Fri, 23 Jun 2023 08:54:48 +0000
Message-ID: <238654.rc1239555115@nixpkgs.nixlore.dev>
In-Reply-To: <238654.patch.e31d94126fa6@nixpkgs.nixlore.dev>
References: <238654@nixpkgs.nixlore.dev> <238654.patch.e31d94126fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238654#discussion_r1239555115
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5542,18 +5542,23 @@ with pkgs;
> [...]
> +    makeSetupHook
> +      {
> +        name = "mesonEmulatorHook";
> +        substitutions = {
> +          crossFile = writeText "cross-file.conf" ''
>                [binaries]
> -              exe_wrapper = ${lib.escapeShellArg (stdenv.targetPlatform.emulator buildPackages)}
> +              exe_wrapper = ${lib.escapeShellArg (stdenv.targetPlatform.emulator pkgs)}

Yep, that change looks correct to me.
