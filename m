From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.phonemizer: init at 2.2.1
Date: Fri, 13 Nov 2020 15:23:53 +0000
Message-ID: <103714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103714
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Part of @Mic92 and my plan to package Mozilla TTS.

This step includes phonemizer, a library to convert text to phonemes.

It supports multiple backends, like espeak and festival. Unfortunately we couldn't get the festival backend to work, so we didn't include it.
```
E           RuntimeError: Command "/nix/store/3jb8rhr9ls6lwmrsahnwcq4v53kv3aw3-festival-2.5.0/bin/festival -b /build/tmpyi73uuuh" returned exit status 255, output is:
E           -=-=-=-=-=- EST Error -=-=-=-=-=-
E           {FND} Feature Token_Method not defined
E
E           -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
E           closing a file left open: /build/tmpyi73uuuh
```
According to https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=687822 we are likely missing two folders, `voices` and `dict`. But for us the festival integration is out of scope for now. The espeak backend works and it's what we are using.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/103714
base-commit: e3cf6e12bc39401e26b4e45ed121e71c828d8d3a
