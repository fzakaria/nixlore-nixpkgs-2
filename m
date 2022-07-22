From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Fri, 22 Jul 2022 09:51:29 +0000
Message-ID: <169116.rc927490411@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc927473201@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc927473201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r927490411
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1911,12 +1907,13 @@ in
>  
>    };
>  
> -  config = mkMerge [
> +  commonConfig = config: let cfg = config.systemd.network; in mkMerge [

@SuperSandro2000 `commonConfig` is an abstraction over the same options in both stage 1 and stage 2. They need different configs, so it has to be a function argument.
