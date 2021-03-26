From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overlays do not work with pkgsCross
Date: Fri, 26 Mar 2021 21:01:44 +0000
Message-ID: <117726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117726
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this overlay:
```nix
self: super:
{
    thing = self.stdenv.mkDerivation
    {
        name = "thing";
        phases = [ "buildPhase" "installPhase" "fixupPhase" ];
        buildPhase = ''
            echo 'int main(){return 0;}' > main.c
            cc -o thing main.c
        '';
        installPhase = ''
            mkdir -p $out/bin
            cp thing $out/bin/
        '';
    };
}
```
I'm able to build `thing` for the buildPlatform:
```
$ nix-build -E 'with (import ./default.nix {}).extend (import ./overlay.nix); thing'
these derivations will be built:
  /nix/store/shh03gv6jdw3kj0cmh4s31xyjs89sa9q-thing.drv
these paths will be fetched (0.01 MiB download, 0.04 MiB unpacked):
  /nix/store/6c47azxacncswc1pllzj28zfzqw40d7c-stdenv-linux
copying path '/nix/store/6c47azxacncswc1pllzj28zfzqw40d7c-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/shh03gv6jdw3kj0cmh4s31xyjs89sa9q-thing.drv'...
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5acq7bj7dfmqk43va43120s8s7r5abs8-thing
shrinking /nix/store/5acq7bj7dfmqk43va43120s8s7r5abs8-thing/bin/thing
strip is /nix/store/xdii8qvch5h8chyp0z2is2qzky565w68-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5acq7bj7dfmqk43va43120s8s7r5abs8-thing/bin
patching script interpreter paths in /nix/store/5acq7bj7dfmqk43va43120s8s7r5abs8-thing
checking for references to /build/ in /nix/store/5acq7bj7dfmqk43va43120s8s7r5abs8-thing...
/nix/store/5acq7bj7dfmqk43va43120s8s7r5abs8-thing
```
However, `thing` is missing from `pkgsCross.aarch64-multiplatform`:
```
$ nix-build -E 'with (import ./default.nix {}).extend (import ./overlay.nix); pkgs.pkgsCross.aarch64-multiplatform.thing'
error: attribute 'thing' missing, at (string):1:63
(use '--show-trace' to show detailed location information)
```
Does `pkgsCross` not work with overlays or am I doing something wrong?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117726
