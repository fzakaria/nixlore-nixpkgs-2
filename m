From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Tue, 29 Jun 2021 23:31:33 +0000
Message-ID: <126141.c870985176@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-870985176
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did anyone figure this out? I've only be able to complete the installation by commeting out sections of the confiuration; once booted into the new system it worked. The problem must be with `nixos-install` and not nix in general.

don't remember where I read the issue, but there may be a regression with `nix-build --store` or lesser likely with `nix-store --extra-substituters`, as those are likely to be the only difference between what I said above, and what nixos-install is calling:
```
        nix-build --out-link "$outLink" --store "$mountPoint" "${extraBuildFlags[@]}" \
            --extra-substituters "$sub" \
            '<nixpkgs/nixos>' -A system -I "nixos-config=$NIXOS_CONFIG" "${verbosity[@]}"
```
A temporary fix could be just building it twice, once without `--store` and `--extra-substitutes`, then again with them supplied. This would essentially be applying the "work-around" listed here.

The drawbacks being:
- configuration has to be evaluated twice, and from a user's perspective, it seems like repeated work to users (technically it is).
- Fills up local /nix/store, which for the installation devices is tmpfs + overlay (heavy on ram usage):
```
    fileSystems."/nix/.rw-store" =
      { fsType = "tmpfs";
        options = [ "mode=0755" ];
        neededForBoot = true;
      };

    fileSystems."/nix/store" =
      { fsType = "overlay";
        device = "overlay";
        options = [
          "lowerdir=/nix/.ro-store"
          "upperdir=/nix/.rw-store/store"
          "workdir=/nix/.rw-store/work"
        ];
```
