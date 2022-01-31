From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop-wayland/schildichat-wayland: writeScript wrapper breaks buildEnv
Date: Mon, 31 Jan 2022 11:08:10 +0000
Message-ID: <157507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157507
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Commit b2eb5f62a7fd94ab58acafec9f64e54f97c508a6 changed some packages to use a new `NIXOS_OZONE_WL` environment variable instead of hardcoding Ozone/Wayland options in wrapper scripts. It also changed some of the *-wayland packages to a `writeScript` script that sets the environment variable and launches the application. However, this breaks `buildEnv` as I discovered when updating my home-manager flake earlier:
```
error: The store path /nix/store/kw1mfjzlay9yrnwl358i7bd3c40g0687-element-desktop-wayland is a file and can't be merged into an environment using pkgs.buildEnv! at /nix/store/kh9y225agr8r95d8kc77hg18k21dy05l-builder.pl line 122.
```
Using `writeScriptBin` instead would put the wrapped script into `$out/bin` and would un-break the `buildEnv` utility.

### Notify maintainers

@wmertens

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.2, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-21.11pre295280.fa0326ce523"`
 - channels(josh): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157507
