From: "noonien" <noonien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-5.10.17 nvidia modules build failed
Date: Sun, 28 Feb 2021 20:33:48 +0000
Message-ID: <114075.c787518198@nixpkgs.nixlore.dev>
In-Reply-To: <114075@nixpkgs.nixlore.dev>
References: <114075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114075#issuecomment-787518198
X-GitHub-Login: noonien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also stops me from upgrading my system. nvidia-x11-455.38-5.10.18 fails with:

```
/build/kernel/nvidia/nv-dma.c: In function 'nv_dma_is_map_resource_implemented':
/build/kernel/nvidia/nv-dma.c:631:37: error: implicit declaration of function 'get_dma_ops' [-Werror=implicit-function-declaration]
  631 |     const struct dma_map_ops *ops = get_dma_ops(dma_dev->dev);
      |                                     ^~~~~~~~~~~
/build/kernel/nvidia/nv-dma.c:631:37: warning: initialization of 'const struct dma_map_ops *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
/build/kernel/nvidia/nv-dma.c:646:16: error: dereferencing pointer to incomplete type 'const struct dma_map_ops'
  646 |     return (ops->map_resource != NULL);
      |                ^~
/build/kernel/nvidia/nv-dma.c:650:1: error: control reaches end of non-void function [-Werror=return-type]
  650 | }
```

Some info:
```
$ nix-run nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.20210120.da3378c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(root): `""`
 - channels(george): `""`
 - nixpkgs: `/run/current-system/nix-channels/nixpkgs`
````

```
boot.kernelPackages = pkgs.linuxPackages_latest;
services.xserver = {
    useGlamor = true;
    videoDrivers = [ "nvidia" ];
};
```

If any more info is required, I'm happy to provide it.
