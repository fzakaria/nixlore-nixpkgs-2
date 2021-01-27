From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-guest-agent: fix start service
Date: Wed, 27 Jan 2021 22:02:57 +0000
Message-ID: <110927.rc565668245@nixpkgs.nixlore.dev>
In-Reply-To: <110927@nixpkgs.nixlore.dev>
References: <110927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110927#discussion_r565668245
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -163,6 +163,8 @@ stdenv.mkDerivation rec {
>                    $out/bin/qemu-kvm \
>                    --add-flags "\$([ -e /dev/kvm ] && echo -enable-kvm)"
>      fi
> +    # Delete empty directory
> +    rm -r $out/var

This variant avoids patching:

```suggestion
    rm -r $out/var
    ln -s /var $out/var
```
