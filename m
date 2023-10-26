From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Thu, 26 Oct 2023 19:09:23 +0000
Message-ID: <260241.rc1373695333@nixpkgs.nixlore.dev>
In-Reply-To: <260241.patch.104ce407fdad@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.patch.104ce407fdad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1373695333
X-GitHub-Login: ElvishJerricco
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

This doesn't seem right. These are [Discoverable Partitions Specification](https://uapi-group.org/specifications/specs/discoverable_partitions_specification/) GUIDs, but you've used them for the partition GUIDs instead of the partition *type* GUIDs.
