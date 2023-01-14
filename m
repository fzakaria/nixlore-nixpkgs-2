From: "brprice" <brprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: load nix db if boot via bootloader
Date: Sat, 14 Jan 2023 17:29:32 +0000
Message-ID: <130383.rc1070353352@nixpkgs.nixlore.dev>
In-Reply-To: <130383.rc1070345666@nixpkgs.nixlore.dev>
References: <130383@nixpkgs.nixlore.dev> <130383.rc1070345666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130383#discussion_r1070353352
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
> @@ -137,11 +137,10 @@ nixos-lib.runTest {
> [...]
> -            enable this option, a writable union file system is mounted
> -            on top of the Nix store to make it appear writable. This is
> -            necessary for tests that run Nix operations that modify the
> -            store.
> +            By default, the Nix store in the VM is writable - a writable
> +            union file system is mounted on top of the shared host Nix
> +            store to make it appear writable. This is necessary for tests
> +            that run Nix operations that modify the store.

Ah, CI made it clear -- I should edit `nixos/doc/manual/development` and then run the `md-to-db.sh` script
