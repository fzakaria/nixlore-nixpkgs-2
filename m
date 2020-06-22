From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Mon, 22 Jun 2020 22:17:24 +0000
Message-ID: <91295.rc443856423@nixpkgs.nixlore.dev>
In-Reply-To: <91295.patch.0ed97a81168b@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev> <91295.patch.0ed97a81168b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#discussion_r443856423
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.nix b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.nix
> @@ -3,6 +3,9 @@
>  pkgs.substituteAll {
>    src = ./raspberrypi-builder.sh;
>    isExecutable = true;
> +  postInstall = "shellcheck $out";
> +  nativeBuildInputs = [pkgs.shellcheck];

I need to verify, but I recall that `nativeBuildInputs` and splicing won't work during cross-compilation when done like here into a NixOS module's expression.

The solution is to use `pkgs.buildPackages` rather than `pkgs`.

```suggestion
  nativeBuildInputs = [pkgs.buildPackages.shellcheck];
```
