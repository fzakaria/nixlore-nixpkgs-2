From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containerd: improve zfs support
Date: Tue, 01 Jun 2021 16:05:25 +0000
Message-ID: <125169.rc643244023@nixpkgs.nixlore.dev>
In-Reply-To: <125169.patch.f2e4cb7f20bc@nixpkgs.nixlore.dev>
References: <125169@nixpkgs.nixlore.dev> <125169.patch.f2e4cb7f20bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125169#discussion_r643244023
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
> @@ -27,7 +40,15 @@ in
> [...]
>  
> -    environment.systemPackages = [pkgs.containerd];
> +    virtualisation.containerd.configFile = lib.mkDefault (settingsFormat.generate "containerd.toml"
> +      config.virtualisation.containerd.settings);
> +
> +    virtualisation.containerd.settings = {
> +      plugins.cri.containerd.snapshotter = lib.mkIf config.boot.zfs.enabled "zfs";
> +      plugins.cri.cni.bin_dir = lib.mkDefault "${pkgs.cni-plugins}/bin";

We might need to spent a few seconds on how potentially resolve for alternative snapshotters. Not that I mean we should address that here, fully. But at least form an idea hat to do if both, `zfs` and e.g. `stargz` are enabled.
