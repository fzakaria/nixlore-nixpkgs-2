From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS module `programs.rust-motd` looses ordering in its configuration
Date: Mon, 29 May 2023 13:54:28 +0000
Message-ID: <234802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234802
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The NixOS module `programs.rust-motd` allows to configure [`rust-motd`](https://github.com/rust-motd/rust-motd) via a Nix expression `settings`. This option is defined here:

https://github.com/NixOS/nixpkgs/blob/041094ad2ff90eab7d3d044c3eaad463666d2caa/nixos/modules/programs/rust-motd.nix#L30-L39

This option must be of type `pkgs.formats.toml.type`, which makes sense since `rust-motd` is indeed configured in TOML. However, `rust-motd` relies quite heavily on the ordering of the options in the TOML file and this ordering is completely lost in Nix.

### Steps To Reproduce

1. Use `programs.rust-motd.enable = true`.
2. Add a `programs.rust-motd.settings`, for instance based on [this example config](https://github.com/rust-motd/rust-motd/blob/8b860a110b148fc010e62fccf34ba0d5e573f14e/example_config.toml).
3. Apply the configuration and log in to a user. Notice your MOTD.
4. Play with the order of the settings in your NixOS configuration. Notice how this affects your MOTD only randomly.

### Expected behavior

I would expect a way to specify the order in which the options appear in `rust-motd` and therefore in the configuration file. I don't have a particular opinion as to how it should be achieved.

### Notify maintainers

@Ma27 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.30, NixOS, 23.11 (Tapir), 23.11.20230527.e108023`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234802
