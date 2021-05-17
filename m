From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arc_unpacker: 2019-01-28 -> 2021-05-17, add darwin build
Date: Mon, 17 May 2021 18:53:09 +0000
Message-ID: <123393.rc633784157@nixpkgs.nixlore.dev>
In-Reply-To: <123393.patch.d78143a21496@nixpkgs.nixlore.dev>
References: <123393@nixpkgs.nixlore.dev> <123393.patch.d78143a21496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123393#discussion_r633784157
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/arc_unpacker/default.nix b/pkgs/tools/archivers/arc_unpacker/default.nix
> @@ -58,5 +52,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/vn-tools/arc_unpacker";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ midchildan ];
> +    platforms = platforms.linux ++ platforms.darwin;

Nix also works on FreeBSD IIRC, so `platforms.unix` would be more adequate. And it probably wouldn't hurt to add `platforms.windows` too, although Nix doesn't support Windows at the moment.

```suggestion
    platforms = platforms.unix ++ platforms.windows;
```
