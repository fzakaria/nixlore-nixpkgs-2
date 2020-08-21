From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Give it a `pname`
Date: Fri, 21 Aug 2020 00:02:16 +0000
Message-ID: <95875.rc474335389@nixpkgs.nixlore.dev>
In-Reply-To: <95875.rc474285273@nixpkgs.nixlore.dev>
References: <95875@nixpkgs.nixlore.dev> <95875.rc474285273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95875#discussion_r474335389
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -16,21 +16,19 @@
> [...]
> -  basename = "gdb-${version}";
> -  version = "9.2";
> -in
> -
>  assert pythonSupport -> python3 != null;
>  
>  stdenv.mkDerivation rec {
> +  pname = "gdb";

Make it just like Binutils: 

https://github.com/NixOS/nixpkgs/blob/7d6e7b3cd3573236a24a3ff39a3a04bcc1a4c9b6/pkgs/development/tools/misc/binutils/default.nix#L25-L45

i.e. we have
```
basename = "gdb";
```
```
pname = targetPrefix + basename;
```
