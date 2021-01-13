From: "hexop" <hexop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mopidy-youtube: 3.1 -> 3.2
Date: Wed, 13 Jan 2021 21:00:28 +0000
Message-ID: <109317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109317
X-GitHub-Login: hexop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

3.2 was released upstream which resolves https://github.com/natumbri/mopidy-youtube/issues/158

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I've tested it using this overlay:
```nix
  let latest-mopidy-youtube = pkgs.mopidy-youtube.overrideAttrs (old: rec {
    pname = "mopidy-youtube";
    version = "3.2";

    src = pkgs.python3Packages.fetchPypi {
      inherit version;
      pname = "Mopidy-YouTube";
      sha256 = "0wmalfqnskglssq3gj6kkrq6h6c9yab503y72afhkm7n9r5c57zz";
    };
  });
```
I believe that this is not optimal for reviewing, would it be better to build using buildEnv, as I've seen in this PR https://github.com/NixOS/nixpkgs/pull/93808 ?

I've been running it for a few days and it works perfectly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109317
base-commit: b1961de94e807056507342be43357a935d254174
