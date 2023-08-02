From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Wed, 02 Aug 2023 17:09:47 +0000
Message-ID: <243242.c1662621948@nixpkgs.nixlore.dev>
In-Reply-To: <243242@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#issuecomment-1662621948
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These changes are also required:
> 
> ```diff
> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> index 3f40a5b2dfa0..7476a4f9040a 100644
> --- a/nixos/modules/system/boot/systemd/initrd.nix
> +++ b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -57,7 +57,6 @@ let
>      "systemd-ask-password-console.service"
>      "systemd-fsck@.service"
>      "systemd-halt.service"
> -    "systemd-hibernate-resume@.service"
>      "systemd-journald-audit.socket"
>      "systemd-journald-dev-log.socket"
>      "systemd-journald.service"
> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> index 19226904e0e0..6ca73349ccb4 100644
> --- a/pkgs/top-level/all-packages.nix
> +++ b/pkgs/top-level/all-packages.nix
> @@ -28515,6 +28515,7 @@ with pkgs;
>      withTpm2Tss = false;
>      withUserDb = false;
>      withUkify = false;
> +    withBootloader = false;
>    };
>    systemdStage1 = systemdMinimal.override {
>      pname = "systemd-stage-1";
> ```

Applied. @flokli Patches reflowed according to the guidelines, let me know if I messed up something.
