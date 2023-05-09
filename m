From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity cannot use nvidia gpu.
Date: Tue, 09 May 2023 18:36:43 +0000
Message-ID: <230851.c1540688525@nixpkgs.nixlore.dev>
In-Reply-To: <230851@nixpkgs.nixlore.dev>
References: <230851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230851#issuecomment-1540688525
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the path of `nvidia-container-cli` to `$out/etc/singularity/singularity.conf` works well.
This once removed from consideration.

Next we have a patched version of ldconfig.
This does not append the path of `nvidia-container-cli` to the config.
The result was an error that `nvidia-container-cli` could not be found, and it could not be started.
```nix
{ config, lib, pkgs, ...}:
{
  nixpkgs.overlays = [ (final: prev: {
    _singularity =
      let
        _ldconfig = final.writeShellScript "ldconfig" ''
          cleanup() {
            rm -f "$TMP"
          }
          trap cleanup EXIT

          TMP=$(mktemp)
          ldconfig -C "$TMP" /run/opengl-driver/lib
          ldconfig -C "$TMP" $@
        '';
      in
      prev.singularity.overrideAttrs (old: {
        postFixup = old.postFixup + lib.optionalString true ''
          substituteInPlace "$out/etc/singularity/singularity.conf" \
            --replace "# ldconfig path =" "ldconfig path = ${_ldconfig}"  # I changed
        '';
      });

    singularity = config.programs.singularity.packageOverriden;
  }) ];

  programs.singularity.enable = true;
  programs.singularity.package = pkgs._singularity;
}
```
