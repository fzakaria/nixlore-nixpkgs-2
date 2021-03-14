From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] onlyoffice-bin: init at 6.1.0
Date: Sun, 14 Mar 2021 19:25:45 +0000
Message-ID: <116343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116343
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

AGPL based office suite with good compatibility for Microsoft Office documents.

Imported from:

https://github.com/icebox-nix/iceberg/blob/a49fa345b53cdf51a480cb53623a8194fb2d4b56/pkgs/office/onlyoffice-bin/default.nix

### Comaintainers wanted :heart:

I need others that want to be co-maintainer on this package, please ping me here and I'll add you.

##### Note on fonts:

OnlyOffice does not distribute unfree fonts, but makes it easy to pick up
any fonts you install. See:

* https://helpcenter.onlyoffice.com/en/installation/docs-community-install-fonts-linux.aspx
* https://www.onlyoffice.com/blog/2020/04/how-to-add-new-fonts-to-onlyoffice-desktop-editors/

As recommended there, you should download

    arial.ttf, calibri.ttf, cour.ttf, symbol.ttf, times.ttf, wingding.ttf

into `~/.local/share/fonts/`, otherwise the default template fonts, and
things like bullet points, will not look as expected.
```
TODO: Find out which of these fonts we'd be allowed to distribute along
      with this package, or how to make this easier for users otherwise.
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I've also checked that it runs on Nix on Ubuntu, works well.

---

CC @LEXUGE @onny @emmanuelrosa @mweinelt @aszlig from https://discourse.nixos.org/t/onlyoffice-desktopeditors-packaged/7226/14

CC @tomberek from https://discourse.nixos.org/t/onlyoffice-on-nixos/4351

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116343
base-commit: 2146f32a18520b4ce8fd18f45955669e08254856
