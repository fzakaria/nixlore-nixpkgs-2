From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule: Unable to override `vendorSha256` when specified as `null`
Date: Sat, 12 Feb 2022 15:14:36 +0000
Message-ID: <159569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159569
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

To package a Go module from vendored source (source with a folder named `vendor` at the project root containing stuff fetched from the packaging system of Go) using `buildGoModule`, one pass `vendorSha256` to it, making the output package's `go-module`
 become an empty string (`""`) instead of a derivation. When someone else want to override the package to make it build from an non-vendored source, she/he needs to provide the `vendorSha256`, but trying to pass it through `overrideAttrs` attribute doesn't work, nor does passing `overrideModAttrs`.

A workaround is passing the `vendorSha256`-related arguments through the parameter of the build function of the package.

Overlay-style overridable mkDerivation might be (one of) the ultimate solution (#119942), but it still has a long way to go.

See  #158486 and https://github.com/ShamrockLee/nixpkgs/blob/singularity-apptainer/pkgs/applications/virtualization/singularity/template.nix for an example.

### Steps To Reproduce
Steps to reproduce the behavior:
1.  Fetch `apptainer` from #158486
2.  See the `apptainer.go-module` in `nix repl` or by `nix eval`, it would be `""` instead of a derivation.
3.  Override `src` through `apptainer.overrideAttrs` to use the master branch of https://github.com/apptainer/apptainer (using flake or`fetchFromGitHub`)
4.  Override `vendorSha256` as `lib.fakeSha256` through `apptainer.overrideAttrs`
5.  See `apptainer.go-module`. A derivation is expected, but it turns out to be `""`.
6.  As this package created by #158486 applies the workaround mentioned above, one can override `vendorSha256` using `appimage.override`. Afterward, `.go-module` should now returns a derivation.

### Expected behavior
There should be a way for users to override `vendorSha256` when it is initially specified as `null`. If it isn't through `overrideAttrs`, it should be documented.

### Notify maintainers

@kalbasit

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.73, NixOS, 21.05.20211019.8fe3b97 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159569
