From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Tue, 04 Jul 2023 09:54:05 +0000
Message-ID: <241373.rc1251796780@nixpkgs.nixlore.dev>
In-Reply-To: <241373.r1512532988@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev> <241373.r1512532988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#discussion_r1251796780
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qemu-vm-writable-store-image.nix b/nixos/tests/qemu-vm-writable-store-image.nix
> @@ -0,0 +1,18 @@
> [...]
> +    virtualisation.useNixStoreImage = true;
> +    virtualisation.writableStore = true;
> +  };
> +
> +  testScript = ''
> +    # Instantiate (i.e. create a *.drv file) in the simplest way possible to
> +    # show that you can actually write to the store.
> +    machine.succeed("nix-instantiate -E 'derivation { name = \"x\"; builder = \"x\"; system = \"x\"; }'")

`nix-instantiate` could do something clever if it sees that the store isn't writable, like switch to the `dummy` in memory store. I don't think it will, but maybe use `nix-store --add`?
