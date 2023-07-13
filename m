From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 13 Jul 2023 12:44:24 +0000
Message-ID: <234651.c1634179762@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1634179762
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While digging into the overriding problem, it came to me that `overrideAttrs` doesn't work as expected for derivations build by `buildPythonPackage` in the current implementation (prior to this patch). It is not only because it doesn't cover the non-passing input arguments, but because the disabled logic, added through direct derivation modification, will get lost after `overrideAttrs`.

```
nix-repl> (pkgs.python3Packages.buildPythonPackage { pname =
"foo"; version = "0.1.0"; src = pkgs.emptyFile; disabled = tr
ue; }).overrideAttrs (_: { })es.buildPythonPackage { pname = «derivation /nix/store/hlkhgm4njsxp8k46qq3arywk8861ba9z-python3.10-foo-0.1.0.drv»

nix-repl> pkgs.python3Packages.buildPythonPackage { pname = "foo"; version = "0.1.0"; src = pkgs.emptyFile; disabled = true; }
error:
       … in the condition of the assert statement

         at /home/shamrock/Projects/NixOS/nixpkgs_optparse/lib/customisation.nix:222:17:

          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |                 ^
          223|       outPath = assert condition; drv.outPath;

       … in the right operand of the IMPL (->) operator

         at /home/shamrock/Projects/NixOS/nixpkgs_optparse/pkgs/development/interpreters/python/mk-python-derivation.nix:256:13:

          255| in lib.extendDerivation
          256|   (disabled -> throw "${name} not supported for interpreter ${python.executable}")
             |             ^
          257|   passthru

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: foo-0.1.0 not supported for interpreter python3.10
«derivation
nix-repl> (pkgs.python3Packages.buildPythonPackage { pname = "foo"; version = "0.1.0"; src = pkgs.emptyFile; disabled = true; }).overrideAttrs (_: { })
«derivation /nix/store/hlkhgm4njsxp8k46qq3arywk8861ba9z-python3.10-foo-0.1.0.drv»
```

The effects of `toPythonModule` survive through `overrideAttrs` as it is implemented through `overrideAttrs`, and is applied prior to the "disabled logic".
