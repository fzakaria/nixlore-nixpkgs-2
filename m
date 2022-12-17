From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `yubioath-flutter` creates a `desktop` entry on `~/.local/share/applications` at build time
Date: Sat, 17 Dec 2022 13:13:54 +0000
Message-ID: <206532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206532
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I installed `yubioath-flutter` a symlink was created from `~/.local/share/applications` to the desktop entry inside the store, this was done outside of Nix.

### Expected behavior
The desktop item should not be linked there as it breaks reproducibility. For example, changing the derivation (and thus its hash) or removing it does not delete the symlink as it is not managed by nix. I am not sure if this is a problem upstream or if the implementation of `mkFlutterApp` is somehow doing this.

### Notify maintainers
@lukegb 

### Metadata
```console
~ ✦ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.82, NixOS, 23.05 (Stoat), 23.05pre434773.b9a0cd40ede`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - channels(mathiassven): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206532
