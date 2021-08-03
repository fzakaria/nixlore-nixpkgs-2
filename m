From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] UHK-agent: Support for Ultimate Hacking Keyboard udev-rules and configuration application
Date: Tue, 03 Aug 2021 11:58:39 +0000
Message-ID: <132420.rc681690487@nixpkgs.nixlore.dev>
In-Reply-To: <132420.patch.51e3445a07f0@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev> <132420.patch.51e3445a07f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420#discussion_r681690487
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/keyboard/uhk.nix b/nixos/modules/hardware/keyboard/uhk.nix
> @@ -0,0 +1,16 @@
> [...]
> +
> +with lib;
> +let
> +  cfg = config.hardware.keyboard.uhk;
> +in
> +{
> +  options.hardware.keyboard.uhk = {
> +    enable = mkEnableOption "non-root access to the firmware of UHK keyboards";

```suggestion
    enable = mkEnableOption ''
    non-root access to the firmware of UHK keyboards.
    You need it when you want to flash a new firmware on the keyboard.
    Access to the keyboard is granted to users in the "input" group.
    You may want to install the uhk-agent package.
    '';
```
Here seems like a better spot to put it (adapted from `hardware.zsa`)
