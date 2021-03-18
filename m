From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jruby: build it from source
Date: Thu, 18 Mar 2021 16:29:53 +0000
Message-ID: <116758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116758
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was inspired for this pull-request following @davidak [post on discourse](https://discourse.nixos.org/t/vision-for-nixpkgs/11950). 
Many VM built software, choose not to build from source since there's no "machine dependent" code.

However part of the power of building from source is ability to change to any commit, or easily apply patch files to the source if needed.

###### Things done

This pull-request changes the JRuby derivation such that it builds from source rather than downloading the release binaries.

```bash
❯ nix-build -A jruby
/nix/store/z9z5dwz76h6f5ccqhakxqd3m8xjhr9lg-jruby-9.2.16.0
❯ ./result/bin/jruby -v
jruby 9.2.16.0 (2.5.7) 2021-03-18 ffffffffff OpenJDK 64-Bit Server VM 15.0.1+0-adhoc..jdk15u-jdk-15.0.1-ga on 15.0.1+0-adhoc..jdk15u-jdk-15.0.1-ga +jit [linux-x86_64]
```

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116758
base-commit: a05293a93c8498ee3b2e72afc91cbfbd04547918
