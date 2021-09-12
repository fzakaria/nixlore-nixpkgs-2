From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] radian: init at 0.5.11 and provide radianWrapper
Date: Sun, 12 Sep 2021 18:22:17 +0000
Message-ID: <137555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137555
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:
lineedit: init at 0.1.6
rchitect: init at 0.3.32

###### Motivation for this change

This PR adds the [`radian` R console](https://pypi.org/project/radian/) along with a couple of its dependencies. It provides `radianWrapper`, similar to `rWrapper` and `rstudioWrapper`, to provide packages to be used with the `radian` shell.

It can be used like so:
```nix
radianWrapper.override {
  packages = with rPackages; [ purrr ]; 
} 
```
Here is an example of it getting built:
```sh
$ nix repl
Welcome to Nix version 2.4pre20210802_47e96bb. Type :? for help.

nix-repl> flake = builtins.getFlake (toString ./.)                                                                    

nix-repl> :b with flake.legacyPackages.x86_64-linux; radianWrapper.override { packages = with rPackages; [ purrr ]; } 
warning: error: plugin-files set after plugins were loaded, you may need to move the flag before the subcommand

this derivation produced the following outputs:
  out -> /nix/store/8hakcfw1zm7v0x5d428mk0nj67qaqprb-radian-wrapper
```
And here is the previous build getting used:
```R
$ /nix/store/8hakcfw1zm7v0x5d428mk0nj67qaqprb-radian-wrapper/bin/radian
R version 4.1.1 (2021-08-10) -- "Kick Things"
Platform: x86_64-pc-linux-gnu (64-bit)

r$> library(purrr)                                                                                                                    
r$> mtcars %>% 
          split(.$cyl) %>% # from base R 
          map(~ lm(mpg ~ wt, data = .)) %>% 
          map(summary) %>% 
          map_dbl("r.squared")          
        4         6         8                                                                                                       
0.5086326 0.4645102 0.4229655                                                                                                                               
```
In particular, the key thing here is making sure `radian` knows about `R_HOME` and `R_LIBS_SITE`, which I verified:
```R
r$> Sys.getenv("R_HOME")
[1] "/nix/store/w57r9xnsfr5snp9pdyqy7xqxq6lgbhay-R-4.1.1/lib/R"

r$> Sys.getenv("R_LIBS_SITE")
[1] "/nix/store/zvbxvifrnqwlwy9zhclbs06x08086nfb-r-boot-1.3-28/library:/nix/store/mqsrh4ykivjh49wmmba8d0gnfawlk0qi-r-class-7.3-19/library:/nix/store/m54bbpls1yj6444vyrfh9if3cacssjcl-r-MASS-7.3-54/library:/nix/store/5gxxm42zjznj2z3ymwqjyf14sblmzdrz-r-cluster-2.1.2/library:/nix/store/mh3iilyaxqq36cxfa0i6qlr761ylc3fh-r-codetools-0.2-18/library:/nix/store/j65lddbycwx009kd595924df27ly4rbp-r-foreign-0.8-81/library:/nix/store/xkdxwjaf0ryfqabxqlpfna3bigw0wb4d-r-KernSmooth-2.23-20/library:/nix/store/icw2qral5naskxl5s152dpbnic945w0c-r-lattice-0.20-44/library:/nix/store/fvk8ripxpbr6sixy6386f1aq27z43kqg-r-Matrix-1.3-3/library:/nix/store/wsnjrc3j9p4qnd79d6wdfrw8sw9nibi1-r-mgcv-1.8-35/library:/nix/store/2jsny9m90a5hi5pz56clkra903wn2cbj-r-nlme-3.1-152/library:/nix/store/a167w7vbc93iyzd4ajkg8inqj78cn61r-r-nnet-7.3-16/library:/nix/store/r0kid1yzdhx9maa3s195bx3rdhfmgrx0-r-rpart-4.1-15/library:/nix/store/nrrkjy221cgpzkqv6zlvx27pdsp49y2j-r-spatial-7.3-14/library:/nix/store/7vnys4dnpyhf3w234l23n4fpdjlv49x3-r-survival-3.2-11/library:/nix/store/5h4x9h0d5h5a6vr6ff7kgrzk16k0g71r-r-purrr-0.3.4/library:/nix/store/gc5bjx2akadw8wap86n561l4pf5vi8dx-r-magrittr-2.0.1/library:/nix/store/89ky56ijslgz3n0gr7a35vlxm14ljzrx-r-rlang-0.4.11/library"

```
I also tested that all 3 of the Python packages built properly with both Python 2 and 3:
```sh
$ nix build .#pythonPackages.lineedit 
$ nix build .#python3Packages.lineedit
$ nix build .#pythonPackages.rchitect
$ nix build .#python3Packages.rchitect
$ nix build .#pythonPackages.radian
$ nix build .#python3Packages.radian
```
This is only my third `nixpkgs` PR, and my first PR touching Python or R. Please feel free to provide any feedback, even if you think it is just a nit! I'm also not sure if this PR is too large; should I make a PR just providing the Python packages, and then make a PR adding the wrapper if there is more discussion needed? Even if I just merged the Python packages, that would simplify my NixOS setup :smile:

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137555
base-commit: 364b5555ee04bf61ee0075a3adab4c9351a8d38c
