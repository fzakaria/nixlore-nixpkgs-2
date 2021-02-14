From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pciutils: use database from hwinfo which is easier to update
Date: Sun, 14 Feb 2021 23:04:22 +0000
Message-ID: <113151.rc575878913@nixpkgs.nixlore.dev>
In-Reply-To: <113151.patch.4e54c31de06d@nixpkgs.nixlore.dev>
References: <113151@nixpkgs.nixlore.dev> <113151.patch.4e54c31de06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113151#discussion_r575878913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pciutils/default.nix b/pkgs/tools/system/pciutils/default.nix
> @@ -30,8 +31,13 @@ stdenv.mkDerivation rec {
> [...]
> -  # Get rid of update-pciids as it won't work.
> -  postInstall = "rm $out/sbin/update-pciids $out/man/man8/update-pciids.8";
> +  postInstall = ''
> +    # Get rid of update-pciids as it won't work ...
> +    rm $out/sbin/update-pciids $out/man/man8/update-pciids.8
> +
> +    # ... but also update database with newer version from hwdata
> +    cp --reflink=auto ${hwdata}/share/hwdata/pci.ids $out/share/pci.ids

```suggestion
    ln -s ${hwdata}/share/hwdata/pci.ids $out/share/pci.ids
```
