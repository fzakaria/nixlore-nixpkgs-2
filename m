From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] castor, gitAndTools.git-interactive-rebase-tool, the-way: disable checks
Date: Mon, 07 Sep 2020 10:38:50 +0000
Message-ID: <97347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97347
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

These three have been broken since https://github.com/NixOS/nixpkgs/pull/95622 as we can't pass `test-threads` twice.

Just disabling the checks for now as 20.09 branch off is close and a proper fix will probably cause a rust rebuild.
```
Running cargo test --release --target x86_64-unknown-linux-gnu --frozen --  --test-threads=1
   Compiling git-interactive-rebase-tool v1.2.1 (/build/source)
    Finished release [optimized] target(s) in 6.78s
     Running target/x86_64-unknown-linux-gnu/release/deps/interactive_rebase_tool-2ed5e41c7143da47
error: Option 'test-threads' given more than once
error: test failed, to rerun pass '--bin interactive-rebase-tool'
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97347
base-commit: 03c2ba6d06dbd8343ac64f05f110fe5b5f724cb7
