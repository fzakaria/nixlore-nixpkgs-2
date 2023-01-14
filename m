From: "brprice" <brprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: load nix db if boot via bootloader
Date: Sat, 14 Jan 2023 17:07:26 +0000
Message-ID: <130383.rc1070345920@nixpkgs.nixlore.dev>
In-Reply-To: <130383.patch.ba5bc4ad2c31@nixpkgs.nixlore.dev>
References: <130383@nixpkgs.nixlore.dev> <130383.patch.ba5bc4ad2c31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130383#discussion_r1070345920
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -98,10 +98,10 @@ There are a few special NixOS options for test VMs:
> [...]
> -:   By default, the Nix store in the VM is not writable. If you enable
> -    this option, a writable union file system is mounted on top of the
> -    Nix store to make it appear writable. This is necessary for tests
> -    that run Nix operations that modify the store.
> +:   By default, the Nix store in the VM is writable - a writable union
> +    file system is mounted on top of the shared host Nix store to make
> +    it appear writable. This is necessary for tests that run Nix
> +    operations that modify the store.

Note that in a02bb00156086b45e68c1112008db506734f8649 the default was changed to `true`, with a `FIXME` comment. I have updated some docs to be consistent with that. Is there a convention so that when/if it gets changed back we will remember to update the docs again?
