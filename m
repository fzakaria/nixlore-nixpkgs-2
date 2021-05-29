From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman-dnsname: init
Date: Sat, 29 May 2021 23:05:10 +0000
Message-ID: <124589.rc641993610@nixpkgs.nixlore.dev>
In-Reply-To: <124589.patch.efba94935227@nixpkgs.nixlore.dev>
References: <124589@nixpkgs.nixlore.dev> <124589.patch.efba94935227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124589#discussion_r641993610
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -97,8 +114,11 @@ in
> [...]
>  
>    config = lib.mkIf cfg.enable {
> +
> +    virtualisation.containers.containersConf.cniPlugins = [ pkgs.cni-plugins ];
> +
>      virtualisation.containers.containersConf.settings = {
> -      network.cni_plugin_dirs = [ "${pkgs.cni-plugins}/bin/" ];
> +      network.cni_plugin_dirs = map (p: "${p}/bin") cfg.containersConf.cniPlugins;

May want to add a `lib.getBin` here just in case.
