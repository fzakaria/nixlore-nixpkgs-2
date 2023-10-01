From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix wait-online on networking.useDHCP default configuration
Date: Sun, 01 Oct 2023 22:58:42 +0000
Message-ID: <258345.rc1342199357@nixpkgs.nixlore.dev>
In-Reply-To: <258345.patch.28ab2b278d78@nixpkgs.nixlore.dev>
References: <258345@nixpkgs.nixlore.dev> <258345.patch.28ab2b278d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258345#discussion_r1342199357
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -2761,6 +2765,24 @@ let
> [...]
>  
> +  commonAssertions = configName: config:
> +    let
> +      cfg = config.systemd.network;
> +      isRequiredForOnline = net: !(elem (net.linkConfig.RequiredForOnline or false) [false "no"]);
> +    in (mkIf cfg.enable {
> +      assertions = [{
> +        assertion = cfg.wait-online.enable -> (!cfg.wait-online.anyInterface -> any id (mapAttrsToList (_k: isRequiredForOnline) cfg.networks));

I don't think we need an assertion for this
