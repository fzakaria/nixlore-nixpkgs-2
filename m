From: "mklca" <mklca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/swap: resolve swapfile issue !232229
Date: Tue, 16 May 2023 15:29:39 +0000
Message-ID: <232243.rc1195345317@nixpkgs.nixlore.dev>
In-Reply-To: <232243.rc1195303409@nixpkgs.nixlore.dev>
References: <232243@nixpkgs.nixlore.dev> <232243.rc1195303409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232243#discussion_r1195345317
X-GitHub-Login: mklca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/swap-file-btrfs.nix b/nixos/tests/swap-file-btrfs.nix
> @@ -32,6 +32,8 @@ import ./make-test-python.nix ({ lib, ... }:
>  
>    testScript = ''
>      machine.wait_for_unit('var-swapfile.swap')
> +    # Ensure the swap file creation script ran to completion without failing when creating the swap file
> +    machine.fail("systemctl is-failed --quiet mkswap-var-swapfile.service")

As tempting as that is I suspect this way of doing things will close the issue sooner than waiting for a new release of systemd.
