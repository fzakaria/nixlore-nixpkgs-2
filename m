From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gollum: 5.1.2 -> 5.2.1 and maintainership transfer
Date: Sat, 27 Feb 2021 19:08:08 +0000
Message-ID: <114584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114584
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@erictapen: Thanks for offering to maintain it! :)

In case it helps: I've used the following update script so far (not in Nixpkgs - it's a generic script that I've used for multiple Ruby pacakges but there might be a better way now (maybe https://github.com/Mic92/nix-update can already handle it)):
```console
$ cat pkgs/applications/misc/gollum/update.sh
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p bundix icu zlib cmake pkg-config openssl

set -o errexit
set -o nounset

readonly BASEDIR="$(dirname $(readlink -f $0))"

pushd "$BASEDIR"
rm -f Gemfile.lock gemset.nix
bundix --magic
rm -rf .bundle vendor
popd
```
**Edit:** Oops, seems like there's also this: https://github.com/NixOS/nixpkgs/blob/59f78c64d196eea739ebfcb8dfe640c4548380a0/pkgs/applications/misc/gollum/default.nix#L27

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114584
base-commit: 76e6896331db36434fde8fee7a5a880f4a8d4e94
