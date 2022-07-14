From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: treewide: unify `export HOME=<writable_dir>`
Date: Thu, 14 Jul 2022 03:32:41 +0000
Message-ID: <181428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181428
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Multiple derivations need to set `HOME` to a temporary directory for write access, but there is no agreement on a standard way to do it, so a quick search shows:

- `export HOME=$(mktemp -d)`
- `export HOME="$(mktemp -d)"`
- `export HOME=$TMPDIR`
- `export HOME=$TMPDIR/home`
- `export HOME="$TMPDIR"`
- `export HOME=$TEMPDIR`
- `export HOME="$TEMPDIR"`
- `export HOME=$TMP`
- `export HOME="$TMP/home"`
- `export HOME=$TEMP`
- `export HOME=tmp`
- `export HOME=$NIX_BUILD_TOP`
- `export HOME=$NIX_BUILD_TOP/fake_home`
- `export HOME=$NIX_BUILD_TOP/fake_home`
- `export HOME="$NIX_BUILD_TOP"`
- `export HOME="$NIX_BUILD_TOP"/home`
- `export HOME=$PWD`
- `export HOME=$PWD/HOME`
- `export HOME=$PWD/home`
- `export HOME=$PWD/test-home`
- `export HOME=$(pwd)/check-phase`
- `export HOME=/Users/$(whoami)`
- `export HOME=$(realpath ../dummy-home)`

### Expected behavior

It should be one standard way to do it.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(smancill): `"darwin, nixpkgs-22.05pre381443.299dbf37b0d, unstable-22.11pre389849.c9ad20e7ebb, home-manager-21.05"`
 - channels(root): `"darwin, nixpkgs-21.05pre295749.02ee434b10e, unstable-21.11pre333180.98747f27ecf"`
 - nixpkgs: `/Users/smancill/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181428
