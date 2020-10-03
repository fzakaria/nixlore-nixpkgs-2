From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrbk: 0.29.1 -> 0.31.3
Date: Sat, 03 Oct 2020 20:23:17 +0000
Message-ID: <99303.rc499179058@nixpkgs.nixlore.dev>
In-Reply-To: <99303.rc499176884@nixpkgs.nixlore.dev>
References: <99303@nixpkgs.nixlore.dev> <99303.rc499176884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99303#discussion_r499179058
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/btrbk/default.nix b/pkgs/tools/backup/btrbk/default.nix
> @@ -36,11 +53,20 @@ stdenv.mkDerivation rec {
>    '';
>  
>    preFixup = ''
> -    wrapProgram $out/sbin/btrbk \
> +    wrapProgram $out/bin/btrbk \
>        --set PERL5LIB $PERL5LIB \
> +      --run 'export program_name=$0' \

`exec -a` does set `$0` for the executed program. If the executed program itself is a (perl or shell) script, it apparently gets overwritten:
```
$ cat p
#!/bin/sh
echo "$0"
$ sh -c "exec -a dollarzero ./p"
/tmp/p
```
lsbtr is a symlink to btrbk, which itself is the wrapper and does `exec -a lsbtr $out/bin/.btrbk-wrapped`, and .btrbk-wrapped is a perl script and sets its $0 to .btrbk-wrapped and cannot find out if it is called as lsblk and behaves as btrbk even when called lsbtr.

My lines work around this and transfer the called executable's name in a separate variable.
