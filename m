From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkYarnPackage: fix uncopied resolutions field
Date: Mon, 06 Feb 2023 15:38:33 +0000
Message-ID: <214952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214952
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Yarn only uses the "resolutions" field in the top-level package.json file of a workspace. While it has been taken into account for mkYarnWorkspace (9801e6e53dc321e860c822f7f3c370e76d218a42), it has not been fixed for mkYarnPackage yet, which also uses the yarn workspace mechanism under the hood.

This change should fix some issues such as [this](https://github.com/NixOS/nixpkgs/issues/203708#issuecomment-1419164188).

###### Things done

- [ ] Tested compilation of all packages that depend on this change using `nix shell github:nixos/nixpkgs#nixpkgs-review --command nixpkgs-review rev HEAD`
- [x] Tested evaluation against some previously broken builds
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214952
base-commit: 330b56465b44ae09110b74f25988380ed622532a
