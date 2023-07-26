From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Wed, 26 Jul 2023 11:18:19 +0000
Message-ID: <245250.rc1274810036@nixpkgs.nixlore.dev>
In-Reply-To: <245250.patch.ec8d30cc50e4@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev> <245250.patch.ec8d30cc50e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1274810036
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/amend-repart-definitions.py b/nixos/modules/image/amend-repart-definitions.py
> @@ -0,0 +1,113 @@
> [...]
> +
> +    If strip_nix_store_prefix is True, `/nix/store` is stripped from the target path.
> +    """
> +    if not closure:
> +        return
> +
> +    copy_files_lines: list[str] = []
> +    with open(closure, "r") as f:

We should write `${closure}/registration` to the partition so people can do:
```
  boot.postBootCommands =
    ''
      # After booting, register the contents of the Nix store
      # in the Nix database in the tmpfs.
      echo "Registering Nix store paths.."
      ${config.nix.package}/bin/nix-store --load-db < /nix/store/nix-path-registration

      # nixos-rebuild also requires a "system" profile and an
      # /etc/NIXOS tag.
      touch /etc/NIXOS
      echo "Setting up system profile.."
      ${config.nix.package}/bin/nix-env -p /nix/var/nix/profiles/system --set /run/current-system
    '';
```
Useful if the target image is not planned to be used as an "appliance" but as a mutable NixOS install.

We could maybe add this as a flag: `image.registerStorePaths` or something
```suggestion
    nix_path_registration_source = closure+"/registration"
    nix_path_registration_target = "nix-path-registration" if strip_nix_store_prefix else "/nix/store/nix-path-registration"
    copy_file_lines.append(f"CopyFiles={nix_path_registration_source}:{nix_path_registration_target}")
    with open(closure+"/store-paths", "r") as f:
```
