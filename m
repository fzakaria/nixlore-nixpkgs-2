From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/netboot: repair testing
Date: Fri, 16 Feb 2024 23:58:05 +0000
Message-ID: <228346.rc1493085490@nixpkgs.nixlore.dev>
In-Reply-To: <228346.patch.5c0bc727e64f@nixpkgs.nixlore.dev>
References: <228346@nixpkgs.nixlore.dev> <228346.patch.5c0bc727e64f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228346#discussion_r1493085490
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1192,7 +1192,7 @@ in
>      # value for the `fileSystems' attribute should be disregarded (since those
>      # filesystems don't necessarily exist in the VM). You can disable this
>      # override by setting `virtualisation.fileSystems = lib.mkForce { };`.
> -    fileSystems = lib.mkIf (cfg.fileSystems != { }) (mkVMOverride cfg.fileSystems);
> +    fileSystems = lib.mkIf (cfg.fileSystems != { }) (lib.mapAttrs (n: v: mkVMOverride v) cfg.fileSystems);

Not sure if we really need this. You could just set `virtualisation.fileSystems` to `{ }` to use just the ones defined in netboot.nix. Is there actually a good reason to mix the ones defined by qemu-vm.nix and netboot.nix?
