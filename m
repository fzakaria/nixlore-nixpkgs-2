From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: enable creating root partition
Date: Thu, 18 May 2023 12:08:07 +0000
Message-ID: <232533.rc1197738883@nixpkgs.nixlore.dev>
In-Reply-To: <232533.patch.ef80e11032c6@nixpkgs.nixlore.dev>
References: <232533@nixpkgs.nixlore.dev> <232533.patch.ef80e11032c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232533#discussion_r1197738883
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/repart.nix b/nixos/modules/system/boot/systemd/repart.nix
> @@ -98,16 +113,31 @@ in
> [...]
> +        # without /sysroot (i.e. to create the root partition), you have to
> +        # explicitly tell it which device to operate on. The service then needs
> +        # to be ordered to run after this device is available.
> +        unitConfig =
> +          let
> +            # Imitates `systemd-escape --path` but will not work correctly for
> +            # corner cases.
> +            escapePath = path: lib.replaceStrings [ "/" ] [ "-" ] (lib.removePrefix "/" path);

We have an escape-path utility in systemd-lib.nix
