From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: preserve meta attributes
Date: Sun, 25 Jun 2023 07:43:58 +0000
Message-ID: <239658.rc1241078630@nixpkgs.nixlore.dev>
In-Reply-To: <239658.rc1241065206@nixpkgs.nixlore.dev>
References: <239658@nixpkgs.nixlore.dev> <239658.rc1241065206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239658#discussion_r1241078630
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/compress-firmware-xz.nix b/pkgs/build-support/kernel/compress-firmware-xz.nix
> @@ -1,8 +1,8 @@
> -{ runCommand }:
> +{ runCommand, lib }:
>  
>  firmware:
>  
> -runCommand "${firmware.name}-xz" {} ''
> +(runCommand "${firmware.name}-xz" {} ''

Looks like it, it wasn't clear from the `runCommand` doc:
```
Run the shell command `buildCommand' to produce a store path named
   `name'.  The attributes in `env' are added to the environment
   prior to running the command.
....
runCommand = name: env: runCommandWith
```
