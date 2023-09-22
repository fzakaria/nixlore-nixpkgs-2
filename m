From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/device-tree: Add more options to the module
Date: Fri, 22 Sep 2023 17:23:11 +0000
Message-ID: <251898.c1731780957@nixpkgs.nixlore.dev>
In-Reply-To: <251898@nixpkgs.nixlore.dev>
References: <251898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251898#issuecomment-1731780957
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

D'oh, thanks. It's been a while since I looked at my device tree configs.

## `compileDTS`

I had a config that was patching the kernel source to include a `.dts` for board with includes from the kernel tree. Using this PR, I replaced that with this slightly shorter, cleaner config and ended up with identical dtbs:

```nix
hardware.deviceTree = {
  dtbSource = let
    kernelDts = pkgs.runCommand "kernelDts" {} ''
      mkdir -p "$out"
      tar xv \
        -f ${config.boot.kernelPackages.kernel.src} \
        -C "$out" \
        --strip-components=1 \
        "linux-${config.boot.kernelPackages.kernel.modDirVersion}/arch/arm/boot/dts"
    '';
    dtb = pkgs.deviceTree.compileDTS {
      name = "my-device-tree";
      dtsFile = ./my-device-tree.dts;
      includePaths = [
        "${lib.getDev config.boot.kernelPackages.kernel}/lib/modules/${config.boot.kernelPackages.kernel.modDirVersion}/source/scripts/dtc/include-prefixes"
        "${kernelDts}/arch/arm/boot/dts"
      ];
    };
  in pkgs.runCommandLocal "dtbs" {} ''
    mkdir -p "$out"
    cp ${dtb} "$out/my-device-tree.dtb"
  '';
};
```

So `dtbSource` and `compileDTS` are definitely useful. The expression above is still a bit clunky though, so either I'm doing something wrong or there's an opportunity to expand the options to handle `dts` that aren't overlays.

## Other testing

- I built another config that has overlays, and everything worked fine.
- I didn't test `dtboBuildExtraPreprocessorFlags`.

## Code review

- Changes LGTM.
- I was surprised to find that `dtboBuildExtraIncludePaths` was a top-level option rather than per-overlay. I don't know if there is a use case for configuring these per-overlay, though.
- I suggest squashing your last two commits into the first two.
