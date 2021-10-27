From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Wed, 27 Oct 2021 13:09:47 +0000
Message-ID: <140792.rc737448884@nixpkgs.nixlore.dev>
In-Reply-To: <140792.patch.9d8ec97bb7f7@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.patch.9d8ec97bb7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r737448884
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -320,25 +351,29 @@ let format' = format; in let
>      ''}
>  
>      echo "copying staging root to image..."
> -    cptofs -p ${optionalString (partitionTableType != "none") "-P ${rootPartition}"} -t ${fsType} -i $diskImage $root/* / ||
> +    cptofs -p ${optionalString (partitionTableType != "none") "-P ${rootPartition}"} \
> +           -t ${fsType} \
> +           -i $diskImage \
> +           $root/${optionalString onlyNixStore "nix/store/"}* / ||

```suggestion
           $root${optionalString onlyNixStore builtins.storeDir}/* / ||
```
