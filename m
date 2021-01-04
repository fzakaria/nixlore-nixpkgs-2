From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 04 Jan 2021 02:49:14 +0000
Message-ID: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing's tested & working yet, just opening a draft so people can chime in, start nitpicking & improving if they want. :slightly_smiling_face: 

I got [ubports/unity8](https://github.com/ubports/unity8) and its compile-time dependencies to compile but that's about it so far. There are rough edges that need to be fixed down the line:

* The commit to Qt5 addresses #76080, as further explained in the commit for `ubuntu-ui-toolkit`
* The ubports-specific click package manager `lomiri.click` is (sadly, unless somehow patched out) needed, currently semi-broken and the derivation in general is very ugly
* Alot of packages are built on random non-master branches of ubports projects. Sometimes it's `xenial`, other times `bionic`, often `xenial_-_qt-5.12` or something that should be noted in the derivation to help with coordinating updates later down the road
* Some packages can prolly be moved out of the `lomiri` set of packages into `all-packages.nix`
* The Qt-"owned" modules from the first commit might be movable into `lomiri` instead, if that's a better place for them?
* All the NixOS modules stuff is missing so far so iunno how to test anything of this
* I already noticed that some binaries try to load completely wrong paths (`${unity8}/bin/indicator-client` looks for `file:///build/source/qml/Panel/Indicators/client/IndicatorsClient.qml`)

###### Motivation for this change
#99090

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
GitHub: https://github.com/NixOS/nixpkgs/pull/108366
base-commit: cf0e54722de364691e529fa994d238b8d49e1708
