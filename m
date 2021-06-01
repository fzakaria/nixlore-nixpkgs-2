From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containerd: improve zfs support
Date: Tue, 01 Jun 2021 18:17:01 +0000
Message-ID: <125169.rc643377848@nixpkgs.nixlore.dev>
In-Reply-To: <125169.rc643244023@nixpkgs.nixlore.dev>
References: <125169@nixpkgs.nixlore.dev> <125169.rc643244023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125169#discussion_r643377848
X-GitHub-Login: Mic92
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

Do we have `stargz` packaged at all? Otherwise I would stick to zfs as a reasonable default. Users should be able to override this if say use zfs and want to use a different snapshot.
