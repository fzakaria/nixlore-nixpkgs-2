From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchfossil: Depend on cacert
Date: Sat, 24 Oct 2020 11:21:02 +0000
Message-ID: <101542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101542
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it, it'll not able to verify SSL certificates, rendering
it mostly useless

###### Motivation for this change

Without this, a derivation like following:
```
fetchfossil {
      name = "fossil";
      url = "https://fossil-scm.org/home";
      rev = "68a78b895e91f10d97ff33c5ea8e143ef32a6c8b";
      # please ignore the sha256, it's dummy, and not the right checksum
      sha256 = "140jp7xzskik0sb6aqjsw7z477a124cxl7dkm80m2nyzjng4pzg5";
}
```
results in:
```
building '/nix/store/inrwc972basshq180bvwzylhn6wlgpbz-fossil-archive-fossil.drv'...
Cloning Fossil https://fossil-scm.org/home [68a78b895e91f10d97ff33c5ea8e143ef32a6c8b] into /nix/store/xkmwlay3pbdqsgawlyq96bgrx77bbnxg-fossil-archive-fossil
Unable to verify SSL cert from fossil-scm.org
  subject: CN = sqlite.org
  issuer:  C = US, O = Let's Encrypt, CN = Let's Encrypt Authority X3
  sha256:  6c8ef57dd980f70468e7b70c93380b54fed4319f06e80a708aa0b700dfeed736
accept this cert and continue (y/N)?
SSL cert declined
Clone done, sent: 0  received: 0  ip:
server returned an error - clone aborted
builder for '/nix/store/inrwc972basshq180bvwzylhn6wlgpbz-fossil-archive-fossil.drv' failed with exit code 1
```
FTR, other builders also depend on `cacert`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101542
base-commit: 2bb011032c865109e0fcf14a5982aa314c6997ae
