From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: add oci-seccomp-bpf-hook
Date: Wed, 02 Sep 2020 07:11:27 +0000
Message-ID: <96761.rc481816402@nixpkgs.nixlore.dev>
In-Reply-To: <96761.rc481480796@nixpkgs.nixlore.dev>
References: <96761@nixpkgs.nixlore.dev> <96761.rc481480796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96761#discussion_r481816402
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -115,8 +121,12 @@ in
> [...]
> -
> -    '' + cfg.containersConf.extraConfig;
> +    '' + (if cfg.enableOciSeccompBpfHook then ''
> +      [engine]
> +      hooks_dir = [
> +        "${config.boot.kernelPackages.oci-seccomp-bpf-hook}",
> +      ]
> +    '' else "") + cfg.containersConf.extraConfig;

Thanks for the hint, fixed as suggested :+1:
