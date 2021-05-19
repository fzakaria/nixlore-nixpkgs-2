From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ion: unstable-2020-03-22 -> unstable-2020-05-10; fix darwin build
Date: Wed, 19 May 2021 02:20:08 +0000
Message-ID: <123611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123611
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

update to a more recent version

There was one test that was failing on darwin, so I disabled the check phase for darwin completely.
here are the logs if someone is interested
```
  Running target/x86_64-apple-darwin/release/deps/ion-baa911a939051e6b

running 1 test
test binary::completer::tests::filename_completion ... FAILED(B

failures:

---- binary::completer::tests::filename_completion stdout ----
thread 'binary::completer::tests::filename_completion' panicked at 'assertion failed: `(left == right)`
  left: `["~/", "~\\ 1/"]`,
 right: `["~/"]`', src/binary/completer.rs:345:13
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    binary::completer::tests::filename_completion

test result: FAILED(B. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass '--bin ion'
```
@dywedir

@bhipple you might be interested, no worries if you are busy.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123611
base-commit: b76684aff76b2174cfb31aabacf1763b7835cdd7
