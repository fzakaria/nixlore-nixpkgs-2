From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mpdscribble: init
Date: Wed, 09 Sep 2020 15:45:14 +0000
Message-ID: <97553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This adds a NixOS service for mpdscribble.

There have been prior attempts at this: https://github.com/NixOS/nixpkgs/pull/23660 https://github.com/NixOS/nixpkgs/pull/9940 https://github.com/NixOS/nixpkgs/pull/6806

###### Things done

I have the module running and working using a configuration of
```nix
services.mpdscribble = {
    enable = true;
    endpoints = {
      "libre.fm" = {
        username = "redacted";
        password = "redacted";
      };
      "last.fm" = {
        username = "redacted";
        password = "redacted";
      };
    };
  }
```

The password is stored either as MD5 or cleartext directly in the config file in the nix store. The description specifically states this.
It is not ideal, but ok for now IMHO. I've opened an issue upstream to support a `password_file` option (https://github.com/MusicPlayerDaemon/mpdscribble/issues/24).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/97553
base-commit: 9726c4ec522c7fc9c3ab5c1e2a9a85a38d573e53
