From: "c0c0n3" <c0c0n3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't switch to flake config on NixOS 21.11
Date: Mon, 10 Jan 2022 19:30:38 +0000
Message-ID: <154317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154317
X-GitHub-Login: c0c0n3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to make NixOS use a Flake-based configuration, the switch command errors out with this message:

> error: unrecognised flag `--extra-experimental-features`
> Try `nix --help` for more information.


### Steps To Reproduce
1. Create a VirtualBox VM using the official NixOS 21.11 minimal 64-bit ISO image.
2. Follow the usual installation steps from the manual to boot into a vanilla NixOS system and log in as `root`.
3. Upgrade the system by running `nixos-rebuild switch --upgrade`.
4. Edit `/etc/nixos/configuration.nix` to add the following stanza:

```nix
nix = {
  package = pkgs.nixFlakes;
  extraOptions = "experimental-features = nix-command flakes";
};
```

5. Create a `/etc/nixos/flake.nix` file with this content:

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-21.11";
  };

  outputs = { self, nixpkgs }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [ ./configuration.nix ];
    };
  };
}
```

6. `cd` to `/etc/nixos` and run

```console
[root@nixos:/etc/nixos]# nixos-rebuild switch --flake .#
```

### Expected behavior
The switch command in step 6 above should succeed? If you omit step 4 above, you get the exact same error---not sure if that's even relevant though.


### Metadata
```console
[root@nixos:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.90, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335119.79c7b6a353e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154317
