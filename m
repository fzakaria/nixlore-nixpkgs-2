From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: fix 404'd patch url
Date: Wed, 28 Sep 2022 21:17:43 +0000
Message-ID: <193373.rc982870194@nixpkgs.nixlore.dev>
In-Reply-To: <193373.patch.cb6fa331a58f@nixpkgs.nixlore.dev>
References: <193373@nixpkgs.nixlore.dev> <193373.patch.cb6fa331a58f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193373#discussion_r982870194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unzip/default.nix b/pkgs/tools/archivers/unzip/default.nix
> @@ -43,7 +43,12 @@ stdenv.mkDerivation rec {
> [...]
>      })
>      (fetchurl {
> -      url = "https://sources.debian.org/data/main/u/unzip/6.0-26/debian/patches/06-initialize-the-symlink-flag.patch";
> +      urls = [
> +        # original link (will be dead eventually):
> +        "https://sources.debian.org/data/main/u/unzip/6.0-26%2Bdeb11u1/debian/patches/06-initialize-the-symlink-flag.patch"
> +
> +        "https://gist.github.com/veprbl/41261bb781571e2246ea42d3f37795f5/raw/d8533d8c6223150f76b0f31aec03e185fcde3579/06-initialize-the-symlink-flag.patch"

```suggestion
        "https://web.archive.org/web/20220928211356/https://sources.debian.org/data/main/u/unzip/6.0-26%2Bdeb11u1/debian/patches/06-initialize-the-symlink-flag.patch"
```
