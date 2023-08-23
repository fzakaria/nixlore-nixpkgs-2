From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hddfancontrol: init at 1.5.1 (plus nixos module)
Date: Wed, 23 Aug 2023 07:37:59 +0000
Message-ID: <239801.rc1302608956@nixpkgs.nixlore.dev>
In-Reply-To: <239801.patch.12b3178bd22e@nixpkgs.nixlore.dev>
References: <239801@nixpkgs.nixlore.dev> <239801.patch.12b3178bd22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239801#discussion_r1302608956
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
> @@ -0,0 +1,64 @@
> [...]
> +    services.hddfancontrol.enable = lib.mkEnableOption "hddfancontrol daemon";
> +
> +    services.hddfancontrol.disks = lib.mkOption {
> +      type = types.listOf types.str;
> +      default = [];
> +      description = ''
> +        Drive(s) to get temperature from
> +      '';

Please wrap all descriptions in `mdDoc` as such:

```suggestion
      description = lib.mdDoc ''
        Drive(s) to get temperature from
      '';
```
