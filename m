From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: fix precise dependency ignorance
Date: Thu, 14 Apr 2022 09:32:19 +0000
Message-ID: <168584.c1098930167@nixpkgs.nixlore.dev>
In-Reply-To: <168584@nixpkgs.nixlore.dev>
References: <168584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168584#issuecomment-1098930167
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there documentation somewhere explaining how these variables are passed to these scripts? Do you have an example invocation illustrating the difference?

@samuela it is documented here <https://nixos.org/manual/nix/stable/expressions/derivations.html>.

The nix manual says:

> Lists of the previous types are also allowed. They are simply concatenated, separated by spaces.

I have a package using the new `autoPatchelfIgnoreMissingDeps` in my `nur-pacakges` repository.
<https://github.com/linyinfeng/nur-packages/blob/f6aaca4206440ccd55e90a5c1e32911cec479c13/pkgs/wemeet/default.nix>

Currently, I am using a workaround, that converts the string into an array, otherwise, it does not work:
https://github.com/linyinfeng/nur-packages/blob/f6aaca4206440ccd55e90a5c1e32911cec479c13/pkgs/wemeet/default.nix#L75-L76
```nix
  installPhase = ''
    # TODO remove after #168584
    declare -a autoPatchelfIgnoreMissingDeps=( $autoPatchelfIgnoreMissingDeps )
```
Remove the workaround and build the package, the build fails. In the log we can find that the python scripts got a wrong `ignore_missing` argument:
```text
...
wemeet> automatically fixing dependencies for ELF files
wemeet> {'ignore_missing': ['libQt5EglDeviceIntegration.so.5 libcudart.so.9.0 '
wemeet>                     'libcudnn.so.7 libnvinfer.so.5 libnvinfer_plugin.so.5'],
wemeet>  'libs': [PosixPath('/nix/store/46bcg26vw326mqq2vc8nckka9y7s0dk8-auto-patchelf-hook/lib'),
...
```
Apply the patch of this pr, the build succeeds (<https://github.com/linyinfeng/nur-packages/commit/762caf7675380b7083304969af06b7c03e2009f8>), the python scripts got correct arguments:
```text
...
wemeet> automatically fixing dependencies for ELF files
wemeet> {'ignore_missing': ['libQt5EglDeviceIntegration.so.5',
wemeet>                     'libcudart.so.9.0',
wemeet>                     'libcudnn.so.7',
wemeet>                     'libnvinfer.so.5',
wemeet>                     'libnvinfer_plugin.so.5'],
wemeet>  'libs': [PosixPath('/nix/store/ici9yldz8iay7f4v0wjrq4ng2q3nl7z1-auto-patchelf-hook/lib'),
...
```
I also wrote a tiny example to illustrate the different:
```nix
let
  drv = { stdenv, autoPatchelfHook }:
    stdenv.mkDerivation {
      name = "example";
      dontUnpack = true;
      installPhase = "mkdir $out";
      nativeBuildInputs = [
        autoPatchelfHook
      ];
      autoPatchelfIgnoreMissingDeps = [
        "dep1"
        "dep2"
        "dep3"
      ];
    };
  # current nixos-unstable (2022-04-14)
  currentPkgs = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/ff9efb0724de5ae0f9db9df2debefced7eb1571d.tar.gz";
  }) {};
  thisPrPkgs = import (builtins.fetchTarball {
    url = "https://github.com/linyinfeng/nixpkgs/archive/ignore-missing.tar.gz";
  }) {};
  
in
{
  current = currentPkgs.callPackage drv {};
  thisPr = thisPrPkgs.callPackage drv {};
}
```
The build log of `nix-build example.nix -A current` contains:
```
...
automatically fixing dependencies for ELF files
{'ignore_missing': ['dep1 dep2 dep3'],
...
```
The build log of `nix-build example.nix -A thisPr` contains:
```
...
automatically fixing dependencies for ELF files
{'ignore_missing': ['dep1', 'dep2', 'dep3'],
...
```
