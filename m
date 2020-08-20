From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Give it a `pname`
Date: Thu, 20 Aug 2020 22:04:50 +0000
Message-ID: <95875.rc474298212@nixpkgs.nixlore.dev>
In-Reply-To: <95875.rc474285273@nixpkgs.nixlore.dev>
References: <95875@nixpkgs.nixlore.dev> <95875.rc474285273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95875#discussion_r474298212
X-GitHub-Login: veprbl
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

@jonringer I would expect the following invariants: `name == "${pname}-${version}"` and `(builtins.parseDrvName name).name == pname`, but this is not always the case for resulting expression.

@Pamplemousse This may be not a hard requirement, but I think it is a good idea to keep surprises to minimum. I suppose we could drop `name` and keep just the `pname` like we did for many other expressions.
