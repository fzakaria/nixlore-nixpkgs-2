From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: Make msize larger to silence warning
Date: Fri, 22 Oct 2021 15:41:30 +0000
Message-ID: <142577.rc734653479@nixpkgs.nixlore.dev>
In-Reply-To: <142577.patch.ecf388e90b68@nixpkgs.nixlore.dev>
References: <142577@nixpkgs.nixlore.dev> <142577.patch.ecf388e90b68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142577#discussion_r734653479
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -110,7 +110,7 @@ rec {
>  
>      echo "mounting Nix store..."
>      mkdir -p /fs${storeDir}
> -    mount -t 9p store /fs${storeDir} -o trans=virtio,version=9p2000.L,cache=loose
> +    mount -t 9p store /fs${storeDir} -o trans=virtio,version=9p2000.L,cache=loose,msize=104857600

```suggestion
    # Set msize=100 MiB to increase performance
    # See https://wiki.qemu.org/Documentation/9psetup#msize
    mount -t 9p store /fs${storeDir} -o trans=virtio,version=9p2000.L,cache=loose,msize=104857600
```
