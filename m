From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin.builder: Example flake throws `both null and not null` error on `system.nixos.revision`
Date: Tue, 02 May 2023 20:45:09 +0000
Message-ID: <229542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229542
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I tried to incorporate the [flake usage example](https://nixos.org/manual/nixpkgs/unstable/#id-1.5.5.6.18) from the docs on darwin.builder into my flake-based macOS configuration. It fails with
```
error: The option `system.nixos.revision` is defined both null and not null, in `<nix-store-path-to-nixpkgs>/flake.nix` and `<nix-store-path-to-nixpkgs>/nixos/modules/profiles/macos-builder.nix`.
```
Assuming it's a problem with my nix configuration, I tried `darwin-rebuild build --flake .#machine1` directly on the [flake usage example](https://nixos.org/manual/nixpkgs/unstable/#id-1.5.5.6.18) from the docs. Again, I get the same error. Am I wrong in assuming that this should at least build the example flake? Any pointers to what I'm doing wrong?

### Steps To Reproduce
1. Create new directory with `flake.nix` from [flake usage example](https://nixos.org/manual/nixpkgs/unstable/#id-1.5.5.6.18).
2. Run `darwin-rebuild build --flake .#machine1` in that directory.
3. Build fails with above error message.

### Expected behavior
I would assume that the build goes through without any error messages.

### Notify maintainers

@Gabriella439

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.4.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.0`
 - channels(peter): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229542
