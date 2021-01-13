From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-5.4.88-modules (aarch64) fails, blocking nixos-unstable
Date: Wed, 13 Jan 2021 10:45:31 +0000
Message-ID: <109252.c759365824@nixpkgs.nixlore.dev>
In-Reply-To: <109252@nixpkgs.nixlore.dev>
References: <109252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109252#issuecomment-759365824
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error ([full log](https://nix-cache.s3.amazonaws.com/log/1yhfy63iaxg1adlzwp91bxf6076863ij-linux-5.4.88-modules-shrunk.drv)):
```
root module: vmw_balloon
modprobe: FATAL: Module vmw_balloon not found in directory /nix/store/877vj59c34mrwa7b6120hdf02rkb5y08-linux-5.4.88-modules/lib/modules/5.4.88
builder for '/nix/store/1yhfy63iaxg1adlzwp91bxf6076863ij-linux-5.4.88-modules-shrunk.drv' failed with exit code 1
```

Seems to be related to `nixos/modules/profiles/all-hardware.nix` (`vmw_balloon` was added in 870375e19d1ec3ad69de7eb1c73c6c80cc214108):
```nix
      # VMware support.
      "mptspi" "vmw_balloon" "vmwgfx" "vmw_vmci" "vmw_vsock_vmci_transport" "vmxnet3" "vsock"
```

Not sure why the `vmw_balloon` kernel module seems to be suddenly gone.

cc @volth (disabled by GitHub...)

Update: ${linux}/lib/modules/5.4.88/kernel/drivers/misc/vmw_balloon.ko.xz is still there so this seems to be something else (~~`modprobe` issue?~~ might be something completely unrelated or a transient failure).
