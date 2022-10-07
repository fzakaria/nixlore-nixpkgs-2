From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: allow use without polkit
Date: Fri, 07 Oct 2022 09:35:50 +0000
Message-ID: <189718.rc989894038@nixpkgs.nixlore.dev>
In-Reply-To: <189718.patch.c90b6a859bba@nixpkgs.nixlore.dev>
References: <189718@nixpkgs.nixlore.dev> <189718.patch.c90b6a859bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189718#discussion_r989894038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -5,6 +5,10 @@ with lib;
>  let
>    cfgFile = pkgs.writeText "reader.conf" config.services.pcscd.readerConfig;
>  
> +  package = if config.security.polkit.enable
> +              then pkgs.pcscliteWithPolkit
> +              else pkgs.pcsclite;

```suggestion
  package = if config.security.polkit.enable then
    pkgs.pcscliteWithPolkit
  else
    pkgs.pcsclite;
```
