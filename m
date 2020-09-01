From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: add oci-seccomp-bpf-hook
Date: Tue, 01 Sep 2020 23:08:42 +0000
Message-ID: <96761.rc481480796@nixpkgs.nixlore.dev>
In-Reply-To: <96761.patch.7e7b68f99e91@nixpkgs.nixlore.dev>
References: <96761@nixpkgs.nixlore.dev> <96761.patch.7e7b68f99e91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96761#discussion_r481480796
X-GitHub-Login: zowoq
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

Could use `optionalString` to avoid the `if then ... else ""`.

```nix
environment.etc."containers/containers.conf".text = ''
  [network]
  cni_plugin_dirs = ["${pkgs.cni-plugins}/bin/"]

  ${lib.optionalString (cfg.enableOciSeccompBpfHook == true) ''
  [engine]
  hooks_dir = [
    "${config.boot.kernelPackages.oci-seccomp-bpf-hook}",
  ]
  ''}

'' + cfg.containersConf.extraConfig;
```
