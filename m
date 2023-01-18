From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild cannot be made to build locally with a remote target
Date: Wed, 18 Jan 2023 22:06:06 +0000
Message-ID: <211459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211459
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

There's no way to get nixos-rebuild to build locally with a nonempty `--target-host`: if `--target-host` is set but `--build-host` is unset, building happens on target host. In the past specifying `--build-host localhost` would have had that effect, but that's not the case anymore since cbd1dc1e725c4661c0ee556b8339b3c50d8a934c (cc @l0b0 @veprbl).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nixos-rebuild --target-host somehost switch`
2. Observe that building happens on target host instead of locally.
3. Observe that documentation says that empty `--build-host` means that building happens locally.

### Expected behavior
First and foremost, there should be *a* way to get stuff built locally with a remote target host.

Secondly, the documentation should correctly describe where building happens for different values of `--build-host`.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Profpatsch as maintainer of nixos-rebuild

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80, NixOS, 23.05 (Stoat), 23.05.git.27e99b84dde`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `""`
 - channels(robryk): `""`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211459
