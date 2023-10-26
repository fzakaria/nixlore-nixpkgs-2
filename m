From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Thu, 26 Oct 2023 19:49:55 +0000
Message-ID: <260241.rc1373742450@nixpkgs.nixlore.dev>
In-Reply-To: <260241.rc1373695333@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.rc1373695333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1373742450
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -266,6 +263,23 @@ let format' = format; in let
> [...]
> +        mkpart BOOT fat32 100MiB ${bootSize} \
> +        set 2 bls_boot on \
> +        mkpart ROOT ext4 ${bootSize} -1
> +      ${optionalString deterministic ''
> +          sgdisk \
> +          --disk-guid=97FD5997-D90B-4AA3-8D16-C1723AEA73C \
> +          --partition-guid=1:C12A7328-F81F-11D2-BA4B-00A0C93EC93B  \
> +          --partition-guid=2:BC13C2FF-59E6-4262-A352-B275FD6F7172  \

Right makes sense now. I reused ids from the next type.
