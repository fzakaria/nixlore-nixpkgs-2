From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Tue, 01 Jun 2021 02:34:16 +0000
Message-ID: <125156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for this change

#121345 is a mess to review because it is just plain too big. I'll rebase #121345 on top of this PR, which will make it hold **only** the Plasma Mobile *shell*. (The "phone GUI environment".)

Those applications are independent from *actual* plasma mobile.

They can seemingly be used (with caveats) on e.g. Phosh.

*Only applications with a release tags are packaged.*

Note that these applications launch just right on my X11 desktop with Awesome WM. No real caveats there AFAICT.

:heavy_check_mark: This PR is **ready** for reviewing.

 - https://www.plasma-mobile.org/2021/05/10/plasma-mobile-gear-may-2021/
 - https://www.plasma-mobile.org/info/plasma-mobile-gear-21-05/

* * *

### Caveats

None of those caveats are bugs in the packaging of these applications.

(Long scary list, not actual packaging bugs)
#### Icons wont work as expected

 - https://bugs.kde.org/show_bug.cgi?id=435236
 - Workaround: https://github.com/samueldr/hack-merged-icons
```nix
{
  # Work around issues with plasma mobile apps on phosh
  #  - https://bugs.kde.org/show_bug.cgi?id=435236
  hacks.mergedIcons = {
    enable = true;

    # Helps with breeze fallback icons under gnome/phosh
    # Otherwise it might use Adwaita
    removeLegacyIcons = true;
    disabledThemes = [
      "Adwaita"
    ];

    # Options that aren't used
    #masqueradeAs = [
    #  "Adwaita" # Doesn't help really
    #];
    #iconThemes = [
    #];
  };
}
```
#### Will not start by default

By default the apps on Phosh (or GNOME too I suppose?) won't start:

> ```
> Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland ro tun on Wayland anyway.
> ```
They'll try to start using `xcb`/X11 and crash. How rude.

The workaround is to force Wayland... Rude...
```nix

{
  environment.variables = {
    QT_QPA_PLATFORM = "wayland";
  };
}
```
It is unclear why those apps are willfully ignoring starting as wayland apps in Phosh (and GNOME I suppose).

#### CSDs in Phosh

While not really an issue, one can *completely disable Qt CSDs* this way:
```nix

{
  environment.variables = {
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
  };
}
```
Seems to me there is a need for some coordination between "phone environments" to properly tell when CSDs are needed and when they're not for docked/undocked modes :/.

## Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Actual tests:

I ran applications on my X11 desktop **and** under Phosh. Apps were *also* ran in their previous releases under Plasma Mobile, but not this most up-to-date branch yet.

**Fully tested:**

 - alligator
 - calindori
 - kalk
 - kclock
 - koko
 - krecorder
 - ktrip
 - ~~kweather~~ (not part of 21.05)
 - ~~plasma-camera~~ (not part of 21.05)
 - plasma-phonebook

**Features untested:**

 - plasma-dialer (dialing/receiving a call... basically ofono integration)
 - spacebar (sms receiving/sending... basically ofono integration)

cc @NixOS/qt-kde

#### TODO

 - [x] Use an update script for Plasma Mobile Gear

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125156
base-commit: 56278b034dd59b4bed9a602e606f76a33216425d
