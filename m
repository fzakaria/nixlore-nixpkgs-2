From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-seccomp-bpf-hook: move to linuxPackages
Date: Tue, 01 Sep 2020 08:27:12 +0000
Message-ID: <96892.c684564723@nixpkgs.nixlore.dev>
In-Reply-To: <96892@nixpkgs.nixlore.dev>
References: <96892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96892#issuecomment-684564723
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the draft: I tried to run it in a nixos-shell like this vm.nix:
```nix
{ pkgs, ... }:
{
  boot.kernelPackages = pkgs.linuxPackages_latest;

  virtualisation = {
    podman.enable = true;
    containers.containersConf.extraConfig = ''
      [engine]
      hooks_dir = [
        "${pkgs.linuxPackages.oci-seccomp-bpf-hook}",
      ]
    '';
  };
}
```

```
> export NIX_PATH=nixpkgs=$PWD && nixos-shell
```

When applying the patch from https://github.com/NixOS/nixpkgs/pull/96761#issuecomment-684510297, then it sill complains to lookup the old kernel sources on runtime:
```
> podman run --annotation io.containers.trace-syscall="of:/tmp/out.json" -it alpine echo hi
…
Error: chdir(/nix/store/37fqbzwkv23r3c340jw7bcy2zl3yn98i-linux-5.4.61-dev/lib/modules/5.8.4/build):
```

If we do not change the kernel packages and remove the 
```nix
boot.kernelPackages = pkgs.linuxPackages_latest;
```
from vm.nix, then it works as expected.
