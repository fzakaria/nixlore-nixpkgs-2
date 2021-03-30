From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nullfs: init at 0.3
Date: Tue, 30 Mar 2021 08:37:57 +0000
Message-ID: <117955.rc603896446@nixpkgs.nixlore.dev>
In-Reply-To: <117955.patch.9c3d134a2919@nixpkgs.nixlore.dev>
References: <117955@nixpkgs.nixlore.dev> <117955.patch.9c3d134a2919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117955#discussion_r603896446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/nullfs/default.nix b/pkgs/tools/filesystems/nullfs/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    #make -C "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" M="$out/build" INSTALL_MOD_PATH="$out" modules_install
> +    # install to userspace
> +    mkdir -p $out/lib/modules/${kernel.modDirVersion}/extra
> +    xz $out/build/${moduleName}.ko
> +    mv $out/build/${moduleName}.ko.xz $out/lib/modules/${kernel.modDirVersion}/extra/
> +    # remove temp files
> +    chmod -R +w $out/build
> +    rm -rf $out/build

```suggestion
    rm -r $out/build
```
