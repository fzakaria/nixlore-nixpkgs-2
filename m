From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: fix build without x11 support
Date: Wed, 25 Jan 2023 22:25:30 +0000
Message-ID: <212465.rc1087248192@nixpkgs.nixlore.dev>
In-Reply-To: <212465.patch.80aa14d7c461@nixpkgs.nixlore.dev>
References: <212465@nixpkgs.nixlore.dev> <212465.patch.80aa14d7c461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212465#discussion_r1087248192
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libepoxy/default.nix b/pkgs/development/libraries/libepoxy/default.nix
> @@ -50,8 +50,10 @@ stdenv.mkDerivation rec {
>    ];
>  
>    mesonFlags = [
> -    "-Dtests=${if doCheck then "true" else "false"}"
> +    "-Degl=${if x11Support then "yes" else "no"}"

```suggestion
    "-Degl=${lib.boolToString x11Support}"
```
