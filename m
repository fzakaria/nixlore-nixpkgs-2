From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: add musl patches
Date: Tue, 26 Oct 2021 12:16:04 +0000
Message-ID: <141973.rc736473384@nixpkgs.nixlore.dev>
In-Reply-To: <141973.patch.1b8f4c03cfc3@nixpkgs.nixlore.dev>
References: <141973@nixpkgs.nixlore.dev> <141973.patch.1b8f4c03cfc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141973#discussion_r736473384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -28,6 +29,29 @@ in stdenv.mkDerivation rec {
> [...]
> +  postPatch = ''
> +    substituteInPlace tools/hid2hci.rules \
> +      --replace /sbin/udevadm ${systemd}/bin/udevadm \
> +      --replace "hid2hci " "$out/lib/udev/hid2hci "
> +    # Disable some tests:
> +    # - test-mesh-crypto depends on the following kernel settings:
> +    #   CONFIG_CRYPTO_[USER|USER_API|USER_API_AEAD|USER_API_HASH|AES|CCM|AEAD|CMAC]
> +    if [[ ! -f unit/test-mesh-crypto.c ]]; then echo "unit/test-mesh-crypto.c no longer exists"; false; fi

```suggestion
    if [[ ! -f unit/test-mesh-crypto.c ]]; then echo "unit/test-mesh-crypto.c no longer exists"; exit; fi
```
