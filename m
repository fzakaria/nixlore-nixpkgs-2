From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovftool: 4.4.1-16812187 -> 4.5.0-20459872
Date: Mon, 20 Feb 2023 14:53:26 +0000
Message-ID: <214663.rc1112051805@nixpkgs.nixlore.dev>
In-Reply-To: <214663.patch.b11de88b221e@nixpkgs.nixlore.dev>
References: <214663@nixpkgs.nixlore.dev> <214663.patch.b11de88b221e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214663#discussion_r1112051805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -177,6 +129,20 @@ stdenv.mkDerivation rec {
> [...]
> +  installCheckPhase = ''
> +    # This is a NixOS 22.11 image (doesn't actually matter) with a 1 MiB root disk that's all zero.
> +    # Make sure that it converts properly.
> +    mkdir -p ovftool-check
> +    cd ovftool-check
> +
> +    $out/bin/ovftool ${./installCheckPhase.ova} nixos.ovf
> +    if [ ! -f nixos.ovf ] || [ ! -f nixos.mf ] || [ ! -f nixos-disk1.vmdk ]; then

```suggestion
    if [[ ! -f nixos.ovf || ! -f nixos.mf || ! -f nixos-disk1.vmdk ]]; then
```
