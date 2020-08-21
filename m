From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: Allow to use any debugger
Date: Fri, 21 Aug 2020 03:04:11 +0000
Message-ID: <95870.rc474382470@nixpkgs.nixlore.dev>
In-Reply-To: <95870.rc474257254@nixpkgs.nixlore.dev>
References: <95870@nixpkgs.nixlore.dev> <95870.rc474257254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95870#discussion_r474382470
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
> @@ -58,10 +60,20 @@ buildPythonPackage rec {
> [...]
>    doCheck = false; # no setuptools tests for the package
>  
> +  postFixup = ''
> +    mkdir -p "$out/bin"
> +    makeWrapper "${debugger}/bin/${debugger.pname}" "$out/bin/pwntools-gdb"
> +  '';
> +
> +  installCheckPhase = ''

Oh interesting!
In the end anyway, because the debugger's binary is wrapped, there is no clear way to test that either `gdb` or `pwndbg` was used.

```shell
python -c 'import pwn; print(pwn.gdb.binary())' # points to the wrapped binary: $out/bin/pwntools-dbg
${debugger}/bin/pwntools-gdb                    # points to either `gdb` or `pwndbg` in the store
```
