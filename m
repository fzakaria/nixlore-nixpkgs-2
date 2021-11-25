From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] picoscope: 7.0.83 -> 7.0.86 + LANG=C
Date: Thu, 25 Nov 2021 18:43:35 +0000
Message-ID: <147394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147394
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Picotech deletes their older packages and the ones referenced in the current derivation go to 404, so I bumped all packages using the python script and verified that it works with the hardware I have available.

Also since the update to picoscope 7.0 I was unable to launch the application with a non English LANG locale (see [comment on the update PR](https://github.com/NixOS/nixpkgs/pull/144833#issuecomment-971883090)), so I added `LANG=C` to the wrapper environment as proposed in the comment there. I'm not sure if this is the correct way to fix this or if this is not even just caused by a misconfiguration of my system.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147394
base-commit: 14217c548b49c1f9c936719cc9838e3b8df83d5d
