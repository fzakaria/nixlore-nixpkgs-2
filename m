From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Tue, 23 Jun 2020 12:18:15 +0000
Message-ID: <91353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- our current nixos-generate-config comes without test and strong typing, which makes it hard to refactor given that it also depends on specific hardware
- It depends on perl at run-time, which adds quite a bit of closure overhead that could be avoided
- Perl has the connotation of a write right only-language which could be avoided by using strictly modern perl features. However this knowledge is not available in our community.
- evidently I have received [high-quality code reviews](https://github.com/NixOS/nixpkgs/pull/88517) in the past in nixpkgs when submitting Rust code, indicating that community knows Rust well and can contribute to it.
- Alternatives to Perl might be other languages i.e. Python/Bash has been considered but rules out:
  - Python: - Also comes with a big run-time closure, + Is well understood by the community, +has optional typing, In the past attempts to rewrite other Perl scripts in Python has been [rejected](https://github.com/NixOS/nixpkgs/pull/48378#issuecomment-434900162)
  - bash: + small dependency closure, - poor builtin string parsing capabilities/data structures/types

The goal of this PR is:

- add hardware-independent, fast tests by mocking the environment to make it easy to refactor
- In a followup PR this port should detect more hardware features in particular:
  - detect CPU and apply appropriate profiles (microcode updates, Intel-graphic drivers)
  - detect storage type (SSD -> change swap settings)
  - detect dedicated graphic cards and apply drivers.
  - detect laptops and apply energy saving settings.
- in a more far-away future it might also detect buggy hardware and apply workarounds.

Please use this PR only for code review and discuss high-level design choices in [RFC 70](https://github.com/NixOS/rfcs/pull/70)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91353
base-commit: 21a21a422498c89d2c87ae07e390501318a5a9ea
