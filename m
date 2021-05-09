From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes ssm-agent for 21.05
Date: Sun, 09 May 2021 00:16:28 +0000
Message-ID: <121758.rc628812195@nixpkgs.nixlore.dev>
In-Reply-To: <121758.patch.4bacd485c0b1@nixpkgs.nixlore.dev>
References: <121758@nixpkgs.nixlore.dev> <121758.patch.4bacd485c0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121758#discussion_r628812195
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ssm-agent.nix b/nixos/modules/services/misc/ssm-agent.nix
> @@ -22,8 +22,8 @@ in {
>      package = mkOption {
>        type = types.path;
>        description = "The SSM agent package to use";
> -      default = pkgs.ssm-agent;
> -      defaultText = "pkgs.ssm-agent";
> +      default = pkgs.callPackage ../../../../pkgs/applications/networking/cluster/ssm-agent { overrideEtc = false; };
> +      defaultText = "pkgs.callPackage ../../../../pkgs/applications/networking/cluster/ssm-agent { overrideEtc = false; }";

```suggestion
      default = pkgs.ssm-agent.override { overrideEtc = false; };
      defaultText = "pkgs.ssm-agent.override { overrideEtc = false; }";
```
