From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Give it a `pname`
Date: Thu, 20 Aug 2020 21:57:07 +0000
Message-ID: <95875.rc474295106@nixpkgs.nixlore.dev>
In-Reply-To: <95875.rc474285273@nixpkgs.nixlore.dev>
References: <95875@nixpkgs.nixlore.dev> <95875.rc474285273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95875#discussion_r474295106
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

do you mind expanding on what you mean by consistency?

The refactor looks like it retains the original behavior for derivation name. (I didn't want to actually build it, so I just pulled outpath from .drv)

```
[14:48:58] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-build -A gdb
these paths will be fetched (6.53 MiB download, 34.07 MiB unpacked):
...
/nix/store/kk517cqri65mpy3bjwhjz0kg8csn52a4-gdb-9.2
[14:55:43] jon@nixos ~/projects/nixpkgs (gdb)
$ nix show-derivation /nix/store/ywpwqspy4c439819yblx5850g8zdscz2-gdb-9.2.drv
{
  "/nix/store/ywpwqspy4c439819yblx5850g8zdscz2-gdb-9.2.drv": {
    "outputs": {
      "out": {
        "path": "/nix/store/3777ik4rss5vbzqyfsaxpmdm9zr21aq7-gdb-9.2"
      }
    },
```
