From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustscan: 1.10.1 -> 2.0.1
Date: Tue, 24 Nov 2020 16:59:48 +0000
Message-ID: <104786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104786
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bump rustscan to `2.0.1` (version reports as `2.0.0`, Cargo.toml still says `2.0.0` https://github.com/RustScan/RustScan/issues/320)
`./result/bin/rustscan -a 127.0.0.1` works

Since this is a breaking version change (`1` to `2`) change is there any documentation that needs updating?

Ignored new tests that required perl and python. Could add them but they don't look too valuable...
https://github.com/RustScan/RustScan/blob/21b92a1d1b8f9a5895705617881551e26bbbf0cf/src/scripts/mod.rs#L454-L473

https://github.com/RustScan/RustScan/blob/master/fixtures/.rustscan_scripts/test_script.py
```python
import sys

print('Python script ran with arguments', str(sys.argv))
```
https://github.com/RustScan/RustScan/blob/master/fixtures/.rustscan_scripts/test_script.pl
```perl
my $total = $#ARGV + 1;
my $counter = 1;
 
# get script name
my $scriptname = $0;
 
print "Total args passed to $scriptname : $total\n";
 
# Use loop to print all args stored in an array called @ARGV
foreach my $a(@ARGV) {
	print "Arg # $counter : $a\n";
	$counter++;
}
```
Maintainer ping: @SuperSandro2000

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS (x86_64)
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104786
base-commit: 715cd2273e06317540c62be45859fc4d7e23aa18
