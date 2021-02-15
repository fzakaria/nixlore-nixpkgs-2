From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pciutils: use database from hwinfo which is easier to update
Date: Mon, 15 Feb 2021 08:18:50 +0000
Message-ID: <113151.rc576008729@nixpkgs.nixlore.dev>
In-Reply-To: <113151.rc575878913@nixpkgs.nixlore.dev>
References: <113151@nixpkgs.nixlore.dev> <113151.rc575878913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113151#discussion_r576008729
X-GitHub-Login: iblech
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

But then pciutils will depend on the full closure of hwdata, right? We wanted to avoid that over at #112644. I'll add a comment to the source!
