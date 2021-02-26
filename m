From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pipewire: 0.3.21 -> 0.3.23
Date: Fri, 26 Feb 2021 17:01:44 +0000
Message-ID: <114482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114482
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New version, new config shenanigans. This release also introduces Pro Audio profiles for applicable soundcards which is nice and all, but also selected by default in this release, which for desktop use is generally not desired. The defaults have been reverted upstream already so it may be reasonable to wait until 0.3.23 before merging this PR.

In the meanwhile I'm currently using pipewire with this PR applied. The config should maybe be refactored into submodules or something. No idea. It works (on my machine) and you can override specific settings from configuration.nix without nuking the rest of the defaults on the side.

Sample configuration.nix, note the quotes in the bluez5 args, pipewire frequently uses periods in config keys and leaving them unquoted makes nix think they are different hierarchy levels.
```nix
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;

    media-session.config.bluez-monitor.properties = {
      # MSBC is not expected to work on all headset + adapter combinations.
      "bluez5.msbc-support" = true;
      "bluez5.sbc-xq-support" = true;
    };
  };
```
###### Motivation for this change

https://gitlab.freedesktop.org/pipewire/pipewire/-/releases/0.3.22
https://gitlab.freedesktop.org/pipewire/pipewire/-/releases/0.3.23

###### Things done

**Config file generation is completely redone, comments on that are very much appreciated.**

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/114482
base-commit: 96e9a7c30b79ff633eb2c48ab42428e63997429f
