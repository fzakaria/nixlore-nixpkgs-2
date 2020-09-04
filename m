From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Fri, 04 Sep 2020 09:53:01 +0000
Message-ID: <97101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix #86040

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Building in sandbox cannot be checked, because `clang` fails, as described in #41099 and #41099:
```log
configure:16875: checking whether the C compiler works
configure:16897: clang    conftest.c  >&5
ld: warning: directory not found for option '-F/System/Library/PrivateFrameworks'
ld: file not found: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```
Building reverse dependencies fails for the same reason. Essentially I have no idea if I broke something for Darwin users and no reasonable way to check it.
```log
error: build of '/nix/store/fzcx83xcq7ni2wrmjm8j6h894zn1b3cd-env.drv' failed
21 package marked as broken and skipped:
ell errbot mergerfs mergerfs-tools meritous torcs torque torrential w_scan wipe wxGTK29 wxGTK30 wxGTK30-gtk3 wxGTK31 wxGTK31-gtk3 wxSVG wxmaxima wxmupen64plus wxsqlite3 wxsqliteplus wyrd

30 package failed to build:
asls diff-pdf elixir elixir_1_6 elixir_1_7 elixir_1_8 elixir_1_9 erlang erlangR20 erlangR21 erlangR23 erlang_javac erlang_odbc erlang_odbc_javac lfe mavproxy mercury plover.stable python27Packages.wxPython python27Packages.wxPython_4_0 python37Packages.wxPython_4_0 python38Packages.wxPython_4_0 rabbitmq-server rebar rebar3 relxExe torchat tsung winpdb wxmac
```
@LnL7 is there any progress with (or even desire to) fixing sandboxing on Darwin?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97101
base-commit: 8fcb5db84c88065ce5e666554cad69244c4cf497
