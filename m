From: "bayazidbh" <bayazidbh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ripgrep-all
Date: Sun, 20 Aug 2023 06:32:09 +0000
Message-ID: <250306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250306
X-GitHub-Login: bayazidbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `ripgrep-all`

### Build log

```
error: builder for '/nix/store/md5x85n2jdc3rxxi8i8nbb63g3qvp866-ripgrep-all-0.9.6.drv' failed with exit code 1;
       last 10 log lines:
       > adapter: poppler
       > adapter: poppler
       > adapter: zip
       > adapter: poppler
       > adapter: pandoc
       > Unknown option --atx-headers.
       > Try pandoc --help for more information.
       > Error: Broken pipe (os error 32)
       > -------------------------------------------------------------------------------
       > ERROR: test1 failed! Could not find the word 'hello' 26 times in the sample data.
       For full logs, run 'nix log /nix/store/md5x85n2jdc3rxxi8i8nbb63g3qvp866-ripgrep-all-0.9.6.drv'.

```

### Additional context

https://discourse.nixos.org/t/ripgrep-all-build-error-on-latest-unstable/31907

> It looks like ripgrep-all is trying to use a the pandoc flag --atx-headers, which no longer exists.
Upstream issue: [Failure on searching epub with pandoc deprecation warning · Issue #115 · phiresky/ripgrep-all · GitHub](https://github.com/phiresky/ripgrep-all/issues/115)
> 
> It looks like it was already fixed: [fixes to postprocessing · phiresky/ripgrep-all@020000c · GitHub](https://github.com/phiresky/ripgrep-all/commit/020000cc77d0d63c5a7b2871e6f22550b4dbc1a0#diff-2ed052dd4f13ac4841c1e3377b4c100faa9330c26d7ccbc30f971f3f87d9e30cR92).
> 
> Updating ripgrep-all to the latest version should fix this, the release in nixpkgs is from 2020-05-19.

### Notify maintainers

@Ma27 @zaninime 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.10-200.fc38.x86_64, Fedora Linux, 38.20230817.0 (Kinoite), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/fenglengshun/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250306
