From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autogen: make man output reproducible
Date: Mon, 16 Nov 2020 19:27:01 +0000
Message-ID: <103986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103986
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```
The man page output embeds the build datetime, injecting some
indeterminism to this otherwise binary reproducible build.

Hardcoding this datetime to timestamp 0 via the MAN_PAGE_DATE env variable.

----

Before:

cat columns.1 | grep "User Commands"
.TH columns 1 "16 Nov 2020" "GNU AutoGen (1.2)" "User Commands"

After:

cat columns.1 | grep "User Commands"
.TH columns 1 "1970-01-01" "GNU AutoGen (1.2)" "User Commands"
```
Edit:

You can use `tmp=$(mktemp -d); cp ./result-man/share/man/man1/columns.1.gz $tmp; cd $tmp; gzip -d columns.1.gz; cat columns.1 | grep "User Commands"` to test the man output.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103986
base-commit: 1e1eb0eb446ea7aa6abd5e90a7c2d61f8f896537
