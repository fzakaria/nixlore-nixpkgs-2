From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: optionally disable overriding fileSystems
Date: Wed, 19 Jul 2023 19:47:05 +0000
Message-ID: <238847.rc1268598582@nixpkgs.nixlore.dev>
In-Reply-To: <238847.rc1268589733@nixpkgs.nixlore.dev>
References: <238847@nixpkgs.nixlore.dev> <238847.rc1268589733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238847#discussion_r1268598582
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1093,11 +1093,12 @@ in
> [...]
> -    # don't necessarily exist in the VM).
> -    fileSystems = mkVMOverride cfg.fileSystems;
> +    # By default, use mkVMOverride to enable building test VMs (e.g. via
> +    # `nixos-rebuild build-vm`) of a system configuration, where the regular
> +    # value for the `fileSystems' attribute should be disregarded (since those
> +    # filesystems don't necessarily exist in the VM). You can disable this
> +    # override by setting `virtualisation.fileSystems = lib.mkForce { };`.
> +    fileSystems = lib.mkIf (cfg.fileSystems != { }) (mkVMOverride cfg.fileSystems);

I picked `{ }` so we don't have to change the signature of the option. If we change `virtualisation.fileSystems` to be nullable we can't just re-use the signature of `fileSystems`.
