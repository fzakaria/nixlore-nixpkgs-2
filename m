From: "pb-" <pb-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clj of pkgs.clojure broken?
Date: Tue, 27 Jul 2021 17:20:16 +0000
Message-ID: <131706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131706
X-GitHub-Login: pb-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems to me that the `clj` command of the Clojure package is broken.

### Steps to reproduce

- Use NixOS 21.05
- Install clojure
- Run `clj`

Expected result: a Clojure REPL wrapped in readline is launched.
Actual result:
```
rlwrap: error: Cannot execute BINDIR/clojure: No such file or directory
```


## Technical details

Looking at the wrapped `clj`script in `/nix/store/wh522kyqs0zbnzl5fqwizljmpbyck5b3-clojure-1.10.3.839/bin/.clj-wrapped`, it appears that `BINDIR` was not substituted:

```sh
#!/nix/store/xvvgw9sb8wk6d2c0j3ybn7sll67s3s4z-bash-4.4-p23/bin/bash

bin_dir=BINDIR

if type -p rlwrap >/dev/null 2>&1; then
  exec rlwrap -r -q '\"' -b "(){}[],^%#@\";:'" "$bin_dir/clojure" "$@"
else
  echo "Please install rlwrap for command editing or use \"clojure\" instead."
  exit 1
fi
```

My understanding of reading the package code is that this [should have been substituted](https://github.com/NixOS/nixpkgs/blob/b4f26c949a6c3324abf9a9302800e108311a5c3e/pkgs/development/interpreters/clojure/default.nix#L37) during the derivation process.

These commands work as expected and start a Clojure REPL:
- `clojure`
- `rlwrap clojure`

Output of `nix-shell -p nix-info --run "nix-info -m"`:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.17, NixOS, 21.05.1590.63ee5cd99a2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131706
