From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] strace: assert isLinux to avoid eval error on darwin
Date: Wed, 03 Mar 2021 11:34:08 +0000
Message-ID: <114974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114974
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
While running queries about `buildInputs`, I ran into an evaluation error in strace that cannot be caught with `tryEval` on darwin. This PR adds an assert that the system is Linux before continuing evaluation.

#### Before
```ShellSession                                                                                                                                                                       
$ nix repl '<nixpkgs>'
Welcome to Nix version 2.4pre20210207_fd6eaa1. Type :? for help.

Loading '<nixpkgs>'...
Added 13459 variables.

nix-repl> strace.buildInputs      
error: attribute 'supportsHost' missing

       at /nix/store/56ghaiixmzzfy0yvm0c8brjrw73zka1y-nixpkgs-21.05pre271547.a964d7094a3/nixpkgs/pkgs/development/tools/misc/strace/default.nix:15:46:

           14|
           15|   buildInputs = [ perl.out ] ++ lib.optional libunwind.supportsHost libunwind; # support -k
             |                                              ^
           16|

nix-repl> 
```
### After
```ShellSession
Welcome to Nix version 2.4pre20210207_fd6eaa1. Type :? for help.

Loading '.'...
Added 13503 variables.

nix-repl> strace
error: assertion '(stdenv).isLinux' failed

       at /Users/siraben/Git/forks/nixpkgs/pkgs/development/tools/misc/strace/default.nix:3:1:

            2|
            3| assert stdenv.isLinux;
             | ^
            4|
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
GitHub: https://github.com/NixOS/nixpkgs/pull/114974
base-commit: 342c7e724eb7fb1f60da3eaf082cfe6ea0df1e8f
