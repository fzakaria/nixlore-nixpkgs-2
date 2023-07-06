From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Thu, 06 Jul 2023 11:48:40 +0000
Message-ID: <241528.rc1254325148@nixpkgs.nixlore.dev>
In-Reply-To: <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1254325148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,112 @@
> [...]
> +      '';
> +    };
> +    nix.settings = lib.mkIf cfg.persistDerivations {
> +      keep-outputs = true;
> +      keep-derivations = true;
> +    };
> +    environment = {
> +      systemPackages = [pkgs.direnv];

```suggestion
      systemPackages = with pkgs; [ direnv ];
```
don't we need nix-direnv? https://github.com/NixOS/nixpkgs/pull/192667/files#diff-ff3b3a796d514f9f77a780213ec8446daf34394c6b097f837cc226231b21af30R16-R19
