From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/netboot: repair testing
Date: Fri, 05 May 2023 13:49:42 +0000
Message-ID: <228346.rc1186120680@nixpkgs.nixlore.dev>
In-Reply-To: <228346.rc1181312155@nixpkgs.nixlore.dev>
References: <228346@nixpkgs.nixlore.dev> <228346.rc1181312155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228346#discussion_r1186120680
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -29,6 +29,22 @@ with lib;
> [...]
> +    virtualisation.mountHostNixStore = mkDefault false;
> +    # We need a Nix store image because the squashfs is not present
> +    # if you perform a direct boot, for example.
> +    virtualisation.useNixStoreImage = mkDefault true;
> +    # Though, we still want a writable store through .rw-store
> +    virtualisation.writableStore = mkDefault true;
> +    # Ideally, we might not want to test the network / firmware.
> +    virtualisation.directBoot = mkDefault true;

You're right, I guarded this behind a proper check that those options actually exist as done in test-instrumentation.
