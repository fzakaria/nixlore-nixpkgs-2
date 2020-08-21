From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Give it a `pname`
Date: Fri, 21 Aug 2020 00:06:30 +0000
Message-ID: <95875.rc474336469@nixpkgs.nixlore.dev>
In-Reply-To: <95875.rc474285273@nixpkgs.nixlore.dev>
References: <95875@nixpkgs.nixlore.dev> <95875.rc474285273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95875#discussion_r474336469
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

His `(builtins.parseDrvName name).name == pname` would fail in the case of cross compiling

however, it would fail from existing behavior as the file currently has:
```
  name =
    stdenv.lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform)
                              (stdenv.targetPlatform.config + "-")
    + basename;
```

to make it not fail, you would need to remove the above code for setting `gdb`
