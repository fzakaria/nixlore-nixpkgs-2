From: "vdot0x23" <vdot0x23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/docker: add extraPackages option
Date: Fri, 05 May 2023 12:40:06 +0000
Message-ID: <230109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230109
X-GitHub-Login: vdot0x23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This permits easier use of some features, e.g. docker checkpoint.

###### Description of changes

The docker daemon needs `criu` in PATH to perform checkpoints, `criu` in turn needs `tar` and `gzip`. I think this is a good way to make that easy to do, as opposed to e.g. a withCriu option as checkpoints are still experimental.

###### Things done

- [x] Tested basic functionality (used this module and option in my `configuration.nix`, then made some docker checkpoints)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230109
base-commit: 9688969ecbbacf510d622a30fec715942a6159bb
