From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cjdns: hot-fix after python39->python310
Date: Mon, 03 Oct 2022 08:39:00 +0000
Message-ID: <194194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194194
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

CJDNS has been failing to build, apparently since the `python3 = python310;` bump: cf. [last successful build](https://hydra.nixos.org/build/180048690#tabs-summary), [first failing build](https://hydra.nixos.org/build/180156993#tabs-summary)

This overrides cjdns to use `python39`.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux

###### Notify the maintainers

@ehmry

P.S. Is there a better tooling to locate the offending patch, than `BAD=2a3df3e7406c07bcf4849fe6a28cbb8002f91e36 ; GOOD=7eb78c6d040df835a754d2abed7760c4da0d5cf0 ; nix-diff $(nix path-info --derivation github:NixOS/nixpkgs/$GOOD#cjdns) $(nix path-info --derivation github:NixOS/nixpkgs/$BAD#cjdns)`?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194194
base-commit: ecf0f7686607418b256db6e63c9ce59a432c86c8
