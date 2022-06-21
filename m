From: "Francesco149" <Francesco149@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] services.dendrite: change ExecStartPre to a list
Date: Tue, 21 Jun 2022 13:48:09 +0000
Message-ID: <178447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178447
X-GitHub-Login: Francesco149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

one might want to append more service pre-start commands to put things such as certificates, keys, etc in the `/run/dendrite` directory. using `ExecStartPre` doesn't allow anything other than `lib.mkForce` . by using `preStart` instead, the user can merge extra commands into it

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage) - **couldn't test this because it complains about nixos-install-tools being blacklisted**
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178447
base-commit: 11cca3460899074fb9ed30a1fd3973582e7f52d2
