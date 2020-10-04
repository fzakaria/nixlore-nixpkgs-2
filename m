From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plasma-workspace: add systementry sessionmanagement patch
Date: Sun, 04 Oct 2020 18:03:35 +0000
Message-ID: <99582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99582
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Systemd v246 hides the interface used by KDE to fetch the user session
details. We're applying this commit from 5.19.90 upgrading the
systementry applet to use the new sessionmanagement API.

Because of this API breakage, the "Switch User" item was absent from
the KDE application laucher.

See the https://github.com/NixOS/nixpkgs/issues/98141 issue for the
full story.

###### Things done
Pick https://invent.kde.org/plasma/plasma-workspace/-/commit/05414ed58d43d87d907326636faac53ae2e7bd60 from upstream.

The missing items are appearing again and are fully functional.

![Screenshot showing the "switch user" item re-appearing in the launch menu](https://user-images.githubusercontent.com/1219785/95022536-3af66300-0678-11eb-8b0f-f96960c53a75.png)

###### How to Test?

I used this trick https://github.com/NixOS/nixpkgs/issues/98141#issuecomment-695153649.

Don't forget to point to your local nixpkgs checkout:

```bash
mid=$(nixops create nixops-kde-test.nix)
nixops modify -d $mid -I nixpkgs=/path/to/your/checkout nixops-kde-test.nix
nixops deploy -d $mid
```

Note for @ttuegel: I'll let you handle the backport (if you're ok with this PR ofc :)).

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99582
base-commit: 788d609c89abb0188491bc41815503bf9811eed5
