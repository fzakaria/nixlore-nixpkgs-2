From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `mkShell` alternative that doesn't include stdenv, for use with `direnv` or impure `nix develop`
Date: Mon, 22 Nov 2021 22:47:26 +0000
Message-ID: <147060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147060
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem you want to solve
I want to use `direnv` (using `nix print-dev-env`) or `nix develop` (or `nix-shell` even) to give me an environment with a set of packages but I don't want to pull in anything from stdenv (unless I requested it). As it is, using `mkShellNoCC` on my system includes `bashInteractive`, `coreutils`, `findutils`, `diffutils`, `gnused`, `gnugrep`, `gawk`, `gnutar`, `gzip`, `bzip2`, `gnumake`, `bash`, `patch`, and `xz`, all in addition to the packages I requested.

Using a shell to reproduce the build environment of an existing package should include all this, but when I'm using `mkShell` it's because I want to add specific dependencies to my existing environment. A pure shell probably needs stdenv, but it just gets in the way with my impure shell.

The fundamental problem here is that `mkShell`/`mkShellNoCC` depends on `stdenv`, and so tools like `nix print-dev-env` pull in all of the stdenv packages too.

### Proposed solution
Add a new library function that acts like `mkShell` except it produces a derivation that itself does not depend on stdenv. `nix develop` should only add the packages that are listed explicitly.

If possible, it should consider doing this only for "impure" shells, and still pull in stdenv for "pure" shells.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147060
