From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Mon, 22 Jan 2024 19:14:03 +0000
Message-ID: <260241.rc1462295192@nixpkgs.nixlore.dev>
In-Reply-To: <260241.patch.1c73ecd3d7fc@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.patch.1c73ecd3d7fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1462295192
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -282,7 +284,7 @@ let
>      format = "qcow2";
>      onlyNixStore = false;
>      label = rootFilesystemLabel;
> -    partitionTableType = selectPartitionTableLayout { inherit (cfg) useDefaultFilesystems useEFIBoot; };
> +    partitionTableType = selectPartitionTableLayout { inherit (cfg) useDefaultFilesystems useEFIBoot; inherit (cfg) useXbootldr; };

```suggestion
    partitionTableType = selectPartitionTableLayout { inherit (cfg) useDefaultFilesystems useEFIBoot useXbootldr; };
```
