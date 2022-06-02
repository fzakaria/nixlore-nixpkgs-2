From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: 1.1.8 -> 1.1.9, fix
Date: Thu, 02 Jun 2022 16:05:36 +0000
Message-ID: <174966.rc888136751@nixpkgs.nixlore.dev>
In-Reply-To: <174966.patch.4e813bbe6f55@nixpkgs.nixlore.dev>
References: <174966@nixpkgs.nixlore.dev> <174966.patch.4e813bbe6f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174966#discussion_r888136751
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/rustdesk/default.nix b/pkgs/applications/networking/remote/rustdesk/default.nix
> @@ -51,10 +52,29 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> +    mkdir -p $VCPKG_ROOT/.vcpkg-root
>      mkdir -p $VCPKG_ROOT/installed/${vcpkg_target}/lib
> +    mkdir -p $VCPKG_ROOT/installed/vcpkg/updates
> +    ln -s ${updates_vcpkg_file} $VCPKG_ROOT/installed/vcpkg/status
> +    mkdir -p $VCPKG_ROOT/installed/vcpkg/info
> +    touch $VCPKG_ROOT/installed/vcpkg/info/libyuv_1.0_x64-linux.list
> +    touch $VCPKG_ROOT/installed/vcpkg/info/libvpx_1.0_x64-linux.list

```suggestion
    touch $VCPKG_ROOT/installed/vcpkg/info/libyuv_1.0_${vcpkg_target}.list
    touch $VCPKG_ROOT/installed/vcpkg/info/libvpx_1.0_${vcpkg_target}.list
```
