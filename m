From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] asciidoc: set revdate
Date: Mon, 01 Feb 2021 14:46:44 +0000
Message-ID: <111572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111572
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://r13y.com/
```

Offset 1, 17 lines modified | Offset 1, 17 lines modified
-- | --
1 | '\"·​t | 1 | '\"·​t
2 | .​\"·​·​·​·​·​Title:​·​a2x | 2 | .​\"·​·​·​·​·​Title:​·​a2x
3 | .​\"·​·​·​·​Author:​·​[see·​the·​"AUTHOR"·​section] | 3 | .​\"·​·​·​·​Author:​·​[see·​the·​"AUTHOR"·​section]
4 | .​\"·​Generator:​·​DocBook·​XSL·​Stylesheets·​vsnapshot·​<http:​/​/​docbook.​sf.​net/​> | 4 | .​\"·​Generator:​·​DocBook·​XSL·​Stylesheets·​vsnapshot·​<http:​/​/​docbook.​sf.​net/​>
5 | .​\"·​·​·​·​·​·​Date:​·​01/​24/​2021 | 5 | .​\"·​·​·​·​·​·​Date:​·​02/​01/​2021
6 | .​\"·​·​·​·​Manual:​·​\·​\& | 6 | .​\"·​·​·​·​Manual:​·​\·​\&
7 | .​\"·​·​·​·​Source:​·​\·​\& | 7 | .​\"·​·​·​·​Source:​·​\·​\&
8 | .​\"·​·​Language:​·​English | 8 | .​\"·​·​Language:​·​English
9 | .​\" | 9 | .​\"
10 | .​TH·​"A2X"·​"1"·​"01/​24/​2021"·​"\·​\&"·​"\·​\&" | 10 | .​TH·​"A2X"·​"1"·​"02/​01/​2021"·​"\·​\&"·​"\·​\&"
11 | .​\"·​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​ | 11 | .​\"·​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​
12 | .​\"·​*·​Define·​some·​portability·​stuff | 12 | .​\"·​*·​Define·​some·​portability·​stuff
13 | .​\"·​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​ | 13 | .​\"·​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​-​
14 | .​\"·​~~~~~~~~~~~~~~~~~~~~~​~~~~~~~~~~~~~~~~~~~~~​~~~~~~~~~~~~~~~~~~~~~​~~ | 14 | .​\"·​~~~~~~~~~~~~~~~~~~~~~​~~~~~~~~~~~~~~~~~~~~~​~~~~~~~~~~~~~~~~~~~~~​~~
15 | .​\"·​http:​/​/​bugs.​debian.​org/​507673 | 15 | .​\"·​http:​/​/​bugs.​debian.​org/​507673
16 | .​\"·​http:​/​/​lists.​gnu.​org/​archive/​html/​groff/​2009-​02/​msg00013.​html | 16 | .​\"·​http:​/​/​lists.​gnu.​org/​archive/​html/​groff/​2009-​02/​msg00013.​html
17 | .​\"·​~~~~~~~~~~~~~~~~~~~~~​~~~~~~~~~~~~~~~~~~~~~​~~~~~~~~~~~~~~~~~~~~~​~~ | 17 | .​\"·​~~~~~~~~~~~~~~~~~~~~~​~~~~~~~~~~~~~~~~~~~~~​~~~~~~~~~~~~~~~~~~~~~​~~


```
###### Things done
Tried to use SOURCE_DATE_EPOCH, but this did not affect the generation of the man pages' dates. Setting the revdate attribute seems to work, but am unfamiliar with docbook or if there is a more canonical method.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111572
base-commit: a93a3ec7155d2f5a0b2fab9496296fe7d95d9966
