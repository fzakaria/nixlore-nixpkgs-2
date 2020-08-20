From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Give it a `pname`
Date: Thu, 20 Aug 2020 22:07:51 +0000
Message-ID: <95875.rc474299340@nixpkgs.nixlore.dev>
In-Reply-To: <95875.rc474285273@nixpkgs.nixlore.dev>
References: <95875@nixpkgs.nixlore.dev> <95875.rc474285273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95875#discussion_r474299340
X-GitHub-Login: jonringer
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

I'm assuming the name construction (which pre dates this pr) would break the pname assertion
