From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns: fix 32-bit builds against glibc
Date: Sun, 03 Apr 2022 16:00:59 +0000
Message-ID: <166534.rc841242795@nixpkgs.nixlore.dev>
In-Reply-To: <166534.patch.6b7bd8d06e62@nixpkgs.nixlore.dev>
References: <166534@nixpkgs.nixlore.dev> <166534.patch.6b7bd8d06e62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166534#discussion_r841242795
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/pdns/default.nix b/pkgs/servers/dns/pdns/default.nix
> @@ -20,6 +20,11 @@ stdenv.mkDerivation rec {
>      libyamlcpp libsodium curl unixODBC openssl systemd lmdb tinycdb
>    ];
>  
> +  # Configure phase requires 64-bit time_t even on 32-bit platforms.
> +  NIX_CFLAGS_COMPILE = lib.optionals stdenv.hostPlaftorm.is32bit [

```suggestion
  NIX_CFLAGS_COMPILE = lib.optionals stdenv.hostPlatform.is32bit [
```
