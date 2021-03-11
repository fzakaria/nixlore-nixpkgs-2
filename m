From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.ipfshttpclient: 0.4.2.post1 -> 0.7.0, rename from ipfsapi
Date: Thu, 11 Mar 2021 20:29:31 +0000
Message-ID: <115984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115984
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This adds ipfshttpclient from https://github.com/ipfs-shipyard/py-ipfs-http-client, which has been renamed from ipfsapi.
The patch changing `VERSION_MAXIMUM` is needed because this library hardcodes a maximum version of IPFS, which is older then the version currently in nixpkgs. It seems to work just fine though.
I think completely removing the old ipfsapi package is fine since that version is from 2017. And while a compatibility layer has been written to make migrations easier, it stopped getting updates at the end of 2019 according to https://github.com/ipfs-shipyard/py-ipfs-http-client/blob/910d11f87f1e22a1d07a684a2ca3852841e07bd7/ipfsapi/__init__.py#L8 and also only works with versions 0.4.x of this library, not 0.5.x or even 0.6.x. To package the compatibility layer, we would need to either patch it to work with the latest version or package an outdated version of this package as well.
The tests start an IPFS daemon, which listens on some ports. The build is usually sandboxed and without internet connection, so this should be perfectly fine, right?
I kept the original maintainer @mguentner, even though he hasn't updated the package since 2017.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115984
base-commit: 46e4c824cb71fdc1119632faf5c20cc50fac54a4
