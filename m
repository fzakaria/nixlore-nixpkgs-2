From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ventoy-bin: 1.0.56 -> 1.0.72
Date: Mon, 28 Mar 2022 14:37:26 +0000
Message-ID: <158365.rc836505212@nixpkgs.nixlore.dev>
In-Reply-To: <158365.patch.37af56dc3621@nixpkgs.nixlore.dev>
References: <158365@nixpkgs.nixlore.dev> <158365.patch.37af56dc3621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158365#discussion_r836505212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -1,48 +1,70 @@
> [...]
> -                 else if withQt5 then "qt5"
> -                 else "";
> +assert withCryptsetup -> cryptsetup != null;
> +assert withXfs -> xfsprogs != null;
> +assert withExt4 -> e2fsprogs != null;
> +assert withNtfs -> ntfs3g != null;
> +assert withGtk3 -> gtk3 != null;
> +assert withQt5 -> qt5 != null;

```suggestion
```
