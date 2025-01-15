From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: writeScript does not patch shebang lines
Date: Wed, 15 Jan 2025 15:59:30 +0000
Message-ID: <215671.c2593317451@nixpkgs.nixlore.dev>
In-Reply-To: <215671@nixpkgs.nixlore.dev>
References: <215671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215671#issuecomment-2593317451
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adjacent, but I'm not sure if it falls in the same scope as this issue or not:

This is also the case in the (non-`trivial`) `write*` functions based on [`pkgs.writers.makeScriptWriter`](https://github.com/NixOS/nixpkgs/blob/239a22c9711c4103e51f15013316ea8f8771a09f/pkgs/build-support/writers/scripts.nix#L91). I gets particularly nasty in e.g. `writePython3Bin` with `doCheck` turned on (the default), causing the linter to complain about the previous shebang, which it now reads as a comment:

```nix
pkgs.writers.writePython3Bin "myscript" { libraries = [ pkgs.python3Packages.requests ]; } ''
  #!/usr/bin/env python3
  print("hello world")
''
```
Building fails with this error:

```bash
error: builder for '/nix/store/f9fjapwkclpsfdypr6fmpcipy91x18rv-myscript.drv' failed with exit code 1;
       last 3 log lines:
       > /nix/store/qh61hrks9lwdvlx41fr1m6pap7j3mi3q-myscript:2:1: E265 block comment should start with '# '
       > #!/usr/bin/env python3
       > ^
       For full logs, run 'nix log /nix/store/f9fjapwkclpsfdypr6fmpcipy91x18rv-myscript.drv'.
```

At least in this case, `makeScriptWriter` does expose an argument for setting the shebang explicitly, in fact, the whole convenience offered by this family of functions is that it sets it to an interpreter with access to the desired libraries. It seems all it is missing is the check for whether the script already has a shebang.

My current best workaround is to strip out the previous shebang manually, for instance like so:

```nix
pkgs.writers.writePython3Bin "myscript" { 
  libraries = [ pkgs.python3Packages.requests ]; 
} (lib.strings.removePrefix "#!/usr/bin/env python3\n" (builtins.readFile ./path/to/my/script.py))
```
