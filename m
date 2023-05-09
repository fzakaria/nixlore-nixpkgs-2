From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity cannot use nvidia gpu.
Date: Tue, 09 May 2023 16:13:14 +0000
Message-ID: <230851.c1540478462@nixpkgs.nixlore.dev>
In-Reply-To: <230851@nixpkgs.nixlore.dev>
References: <230851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230851#issuecomment-1540478462
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does setting the `ldconfig path` to make ldconfig search in `/run/opengl-driver/lib` help?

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
            --replace "# nvidia-container-cli path =" "nvidia-container-cli path = ${prev.nvidia-docker}/bin/nvidia-container-cli" \
            --replace "# ldconfig path =" "ldconfig path = ${_ldconfig}"
        '';
      });

    singularity = config.programs.singularity.packageOverriden;
  }) ];

  programs.singularity.enable = true;
  programs.singularity.package = pkgs._singularity;
}
```

This is modified from the configuration proposed by @SomeoneSerge (https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1104385813). There's also [an SO question](https://stackoverflow.com/questions/59970017/how-is-the-libs-path-run-opengl-driver-injected-into-nix-binaries-like-compto) (probably) related to this topic.
