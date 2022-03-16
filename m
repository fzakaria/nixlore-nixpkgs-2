From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add option neededForBoot
Date: Wed, 16 Mar 2022 09:21:48 +0000
Message-ID: <155017.rc827788928@nixpkgs.nixlore.dev>
In-Reply-To: <155017.patch.f2365636f85e@nixpkgs.nixlore.dev>
References: <155017@nixpkgs.nixlore.dev> <155017.patch.f2365636f85e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155017#discussion_r827788928
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -295,6 +295,12 @@ let
>            description = "Wether to enable wol on this interface.";
>          };
>        };
> +
> +      neededForBoot = mkOption {
> +        type = types.bool;
> +        default = true;
> +        description = "Whether to depend on the presence of this device on boot. Set this to false if this is a pluggable ethernet device (like an Ethernet USB dongle).";

Can you break up this line?
```suggestion
        description = ''
          Whether to depend on the presence of this device on boot.
          Set this to <literal>false</literal> if this is a pluggable ethernet device (like an Ethernet USB dongle).
        '';
```
