From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: Disable kernel-dependent test test-mesh-crypto
Date: Sat, 15 May 2021 04:54:24 +0000
Message-ID: <123011.rc632895733@nixpkgs.nixlore.dev>
In-Reply-To: <123011.patch.05c517698dcf@nixpkgs.nixlore.dev>
References: <123011@nixpkgs.nixlore.dev> <123011.patch.05c517698dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123011#discussion_r632895733
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -48,6 +48,11 @@ in stdenv.mkDerivation rec {
>      substituteInPlace tools/hid2hci.rules \
>        --replace /sbin/udevadm ${systemd}/bin/udevadm \
>        --replace "hid2hci " "$out/lib/udev/hid2hci "
> +  '' + lib.optionalString doCheck ''
> +    # Disable some tests:
> +    # - test-mesh-crypto depends on the following kernel settings:
> +    #   CONFIG_CRYPTO_[USER|USER_API|USER_API_AEAD|USER_API_HASH|AES|CCM|AEAD|CMAC]
> +    echo 'int main() { return 77; }' > unit/test-mesh-crypto.c

```suggestion
    if [[ ! -f unit/test-mesh-crypto.c ]]; then echo "unit/test-mesh-crypto.c no long exists"; false; fi
    echo 'int main() { return 77; }' > unit/test-mesh-crypto.c
```
