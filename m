From: "leiflm" <leiflm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: cross-file: fix used linker
Date: Mon, 14 Jun 2021 13:45:26 +0000
Message-ID: <126567.c860697077@nixpkgs.nixlore.dev>
In-Reply-To: <126567@nixpkgs.nixlore.dev>
References: <126567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126567#issuecomment-860697077
X-GitHub-Login: leiflm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This cross file is for use in Nix shells

Then feel free to close this PR.

> There are various linker issues, but this sounds package specific to me.

By "package" you mean the software I'm cross-compiling? If so, it seems, that lots of software is affected.

> Autoconf and Meson should use the same linker, all things being equal.

Sure. I'm just not familiat with the modifications (environment variables, wrapper scripts, etc.) Nix applies inside the nix-shell and the (patched) evaluation by the involed tools. I can merely say that I've never had to use another linker before (i.e. on Fedora).

I'm using VSCode, which doesn't [get along _that_ well with nix-shell(s)](https://github.com/arrterian/nix-env-selector/issues/55#issuecomment-857660306). To cross compile more easily (i.e. _without_ spawning a new nix-shell on every build), I pass a cross-file to the Meson Extension. The cross-file is generated inside a nix-shell using the following python script:
```py
#!/usr/bin/env python3

import os
from string import Template
from shutil import which
from pathlib import Path
from typing import List

machine_file_template_string="""
[built-in options]
c_args = [$NIX_CFLAGS_COMPILE]
c_link_args = [$NIX_LDFLAGS]

[properties]
needs_exe_wrapper = true

[host_machine]
system = 'linux'
cpu_family = 'arm'
cpu = 'armv7l'
endian = 'little'

[binaries]
ar = '$AR'
as = '$AS'
c = '$CC'
cpp = '$CXX'
# c_ld = 'bfd' creates broken binaries. Using stderr leads to SEGV
c_ld = 'gold'
nm = '$NM'
ranlib = '$RANLIB'
readelf = '$READELF'
size = '$SIZE'
strip = '$STRIP'
pkgconfig = '$PKG_CONFIG'"""

machine_file_template = Template(machine_file_template_string)

# expand/filter environment variables
def expand_env_vars():
    for (key, value) in os.environ.items():
        # handle flags
        if 'FLAGS' in key:
            values = list(filter(lambda s: s != '', value.split(' ')))
            filtered_values: List[str] = []
            # filter invalid rpaths:
            i = 0
            while i < len(values):
                if values[i] == '-rpath':
                    rpath = values[i + 1]
                    if not Path(rpath).exists():
                        # NIX_LDFLAGS contains non-existend paths which will make meson fail.
                        print(f"# rpath {rpath} does not exist! Filtered.")
                        i += 2
                        continue
                filtered_values.append(values[i])
                i += 1
            values = "', '".join(filtered_values)
            os.environ[key] = f"'{values}'"
            continue
        # handle executables
        absolute_path = which(value)
        if absolute_path:
            os.environ[key] = absolute_path

expand_env_vars()
print(machine_file_template.safe_substitute(os.environ))
```
Maybe this information is helpful to others who are having issues with using Meson on Nix for cross-compilation.
