From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 12 Apr 2023 17:24:43 +0000
Message-ID: <169116.rc1164431832@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1164376744@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1164376744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1164431832
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -28,9 +28,160 @@ let
> [...]
>  
>  {
> +  imports = [(mkIf config.boot.initrd.network.enable {
> +    # Note this is if initrd.network.enable, not if
> +    # initrd.systemd.network.enable. By setting the latter and not the
> +    # former, the user retains full control over the configuration.
> +    boot.initrd.systemd.network = mkMerge [(genericDhcpNetworks true) interfaceNetworks];
> +  })];

Pretty much exclusively to avoid re-indenting the entire file. The `config` definition is within a `mkIf` that doesn't apply here. I would actually very much appreciate a suggestion on how to do this better. If others think I ought to just do the reindentation anyway, we can do that.
