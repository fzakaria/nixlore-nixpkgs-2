From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add/fix darwin support for various virt-manager dependencies
Date: Sun, 27 Mar 2022 09:11:19 +0000
Message-ID: <152348.rc835876499@nixpkgs.nixlore.dev>
In-Reply-To: <152348.patch.53f84edacfda@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev> <152348.patch.53f84edacfda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348#discussion_r835876499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -141,6 +141,7 @@ stdenv.mkDerivation rec {
>      sed -i '0,/qemuxml2argvtest/{/qemuxml2argvtest/d;}' tests/meson.build
>    '' + optionalString isDarwin ''
>      sed -i '/qemucapabilitiestest/d' tests/meson.build
> +    sed -i '/vircryptotest/d' tests/meson.build

```suggestion
    sed -i tests/meson.build \
      -e '/qemucapabilitiestest/d' \
      -e '/vircryptotest/d' tests/meson.build
```
