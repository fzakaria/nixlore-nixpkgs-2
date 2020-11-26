From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clamav: enable unit tests, add libjson-c, disable rar explicitly
Date: Thu, 26 Nov 2020 21:51:54 +0000
Message-ID: <105074.rc531234184@nixpkgs.nixlore.dev>
In-Reply-To: <105074.patch.47134948c812@nixpkgs.nixlore.dev>
References: <105074@nixpkgs.nixlore.dev> <105074.patch.47134948c812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105074#discussion_r531234184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/clamav/default.nix b/pkgs/tools/security/clamav/default.nix
> @@ -31,8 +32,11 @@ stdenv.mkDerivation rec {
>      "--with-xml=${libxml2.dev}"
>      "--with-openssl=${openssl.dev}"
>      "--with-libcurl=${curl.dev}"
> +    "--with-libjson=${json_c.dev}"
>      "--with-system-libmspack"
>      "--enable-milter"
> +    "--disable-unrar" # disable unrar because it's non-free and because it requires some extra patching to work properly

```suggestion
    "--disable-unrar" # disable unrar because it's non-free and requires some extra patching to work properly
```
