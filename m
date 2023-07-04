From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Tue, 04 Jul 2023 10:03:59 +0000
Message-ID: <241373.rc1251811069@nixpkgs.nixlore.dev>
In-Reply-To: <241373.patch.289dd2213267@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev> <241373.patch.289dd2213267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#discussion_r1251811069
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -740,10 +726,13 @@ in
> [...]
>  
> -          As an alternative, you can use a bootloader which will provide you
> -          with a full NixOS system image containing a Nix store and
> -          avoid mounting the host nix store through
> -          {option}`virtualisation.mountHostNixStore`.
> +          The Nix store image is built just-in-time right before the VM is
> +          started. Because it does not produce another derivation, the image is
> +          not cached between invocations and never lands in the binary cache.

```suggestion
          not cached between invocations and never lands in the store or binary cache.
```
