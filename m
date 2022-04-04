From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] cudatoolkit: 10.2 -> 11.5
Date: Mon, 04 Apr 2022 22:58:54 +0000
Message-ID: <167250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167250
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also downgrade cudatoolkit_11: 11.5 -> 11.4 until pytorch 1.11 passes staging

###### Description of changes

As discussed in: https://github.com/NixOS/nixpkgs/pull/166784/#issuecomment-1086762659
The motivation is to build as many packages as possible with the "defaults": sharing cuda, cudnn, magma, and nccl instances and simplifying overlays.
This is a major bump for cuda version, but a small step in pruning this garden:)

###### Things done

- Built on platform(s)
  - [x] [x86_64-linux](https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/169)
- [ ] (inprogress) Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)

CC @NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167250
base-commit: 4097e922f6e877fccb1fd96a54ad09d0d9bf26ed
