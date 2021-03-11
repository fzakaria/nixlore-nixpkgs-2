From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Thu, 11 Mar 2021 20:43:25 +0000
Message-ID: <115841.rc592708098@nixpkgs.nixlore.dev>
In-Reply-To: <115841.patch.523a8f2929c2@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev> <115841.patch.523a8f2929c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#discussion_r592708098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -57,8 +56,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs =
> -    [ zlib pam ]
> -    ++ lib.filter (p: p != null) [ ncurses systemd perl ];
> +    [ zlib pam ncurses perl ]
> +    ++ lib.optional (!stdenv.hostPlatform.isMusl) systemd;

```suggestion
    ++ lib.optional !stdenv.hostPlatform.isMusl systemd;
```
