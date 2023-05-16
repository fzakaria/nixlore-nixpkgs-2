From: "mklca" <mklca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/swap: resolve swapfile issue !232229
Date: Tue, 16 May 2023 15:19:55 +0000
Message-ID: <232243.rc1195332258@nixpkgs.nixlore.dev>
In-Reply-To: <232243.rc1195303409@nixpkgs.nixlore.dev>
References: <232243@nixpkgs.nixlore.dev> <232243.rc1195303409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232243#discussion_r1195332258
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

Yeah, that's exactly the problem: it's a `Type=oneshot` with `RemainAfterExit=no` service, which means that after it runs it no longer is considered active by `systemd`.
