From: "nothingnesses" <nothingnesses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgs.vscode-extensions.matklad.rust-analyzer` fails to build
Date: Sun, 31 Oct 2021 17:13:04 +0000
Message-ID: <144011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144011
X-GitHub-Login: nothingnesses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`pkgs.vscode-extensions.matklad.rust-analyzer` fails to build, with the errors:
```console
$ nix build -f '<nixpkgs>' pkgs.vscode-extensions.matklad.rust-analyzer
builder for '/nix/store/3c70ni2db6x5y3jlcsjwk14npf5m1h2n-vscode-extension-rust-analyzer-0.2.751.drv' failed with exit code 1; last 4 log lines:
  unpacking sources
  unpacking source archive /nix/store/c5hzsmkddi1nk32mw7vldvyhfscigbjr-rust-analyzer-0.2.751-vsix/rust-analyzer.zip
  unzip:  cannot find or open /nix/store/c5hzsmkddi1nk32mw7vldvyhfscigbjr-rust-analyzer-0.2.751-vsix/rust-analyzer.zip, /nix/store/c5hzsmkddi1nk32mw7vldvyhfscigbjr-rust-analyzer-0.2.751-vsix/rust-analyzer.zip.zip or /nix/store/c5hzsmkddi1nk32mw7vldvyhfscigbjr-rust-analyzer-0.2.751-vsix/rust-analyzer.zip.ZIP.
  do not know how to unpack source archive /nix/store/c5hzsmkddi1nk32mw7vldvyhfscigbjr-rust-analyzer-0.2.751-vsix/rust-analyzer.zip
[0 built (1 failed)]
error: build of '/nix/store/3c70ni2db6x5y3jlcsjwk14npf5m1h2n-vscode-extension-rust-analyzer-0.2.751.drv' failed
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix build -f '<nixpkgs>' pkgs.vscode-extensions.matklad.rust-analyzer`.

### Expected behavior
The package builds without errors.

### Additional context
The directory "/nix/store/c5hzsmkddi1nk32mw7vldvyhfscigbjr-rust-analyzer-0.2.751-vsix/" is empty. When I initially ran the build command, the output was different. It included something along the lines of "(0.0 MiB DL)", so it seems to have failed to download some data.

### Notify maintainers

@oxalica

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.55 MiB download, 2.68 MiB unpacked):
  /nix/store/07fzcdh37aa0gypf14rlhh67wbxp75rd-bash-interactive-5.1-p8-info
  /nix/store/131aq7qch2h8cd96nfqami97hq0kvhlk-bash-interactive-5.1-p8-man
  /nix/store/4fhkpf5cag2r0lwzhhfk9gv57h7yjyic-bash-interactive-5.1-p8-doc
  /nix/store/hkwbmwg2bzhrrjvwc1xassxcfy0ci76c-bash-interactive-5.1-p8-dev
  /nix/store/pybf1zwa09n15lc2dgnbpnm3a8jwiraq-nix-info
copying path '/nix/store/4fhkpf5cag2r0lwzhhfk9gv57h7yjyic-bash-interactive-5.1-p8-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/hkwbmwg2bzhrrjvwc1xassxcfy0ci76c-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/07fzcdh37aa0gypf14rlhh67wbxp75rd-bash-interactive-5.1-p8-info' from 'https://cache.nixos.org'...
copying path '/nix/store/131aq7qch2h8cd96nfqami97hq0kvhlk-bash-interactive-5.1-p8-man' from 'https://cache.nixos.org'...
copying path '/nix/store/pybf1zwa09n15lc2dgnbpnm3a8jwiraq-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.19_1, void, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.12`
 - channels(a): `"home-manager, nixpkgs-21.11pre326545.9303cc04458"`
 - nixpkgs: `/home/a/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144011
