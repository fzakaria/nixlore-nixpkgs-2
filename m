From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] {documentation-highlighter,zsh-clipboard}: Remove dependency on Nix files
Date: Tue, 24 Jan 2023 00:31:31 +0000
Message-ID: <212336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212336
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
`pkgs.documentation-highlighter` and `pkgs.zsh-clipboard` currently depend on the Nix files that define them, meaning that they have to be rebuilt whenever those files change. This PR fixes that.

Note that the NixOS and nixpkgs manuals depend on `documentation-highlighter` (ping @grahamc), I verified that they still build.

This was noticed while working on https://github.com/NixOS/nixpkgs/pull/211832.

###### Things done

On x86_64-linux:
- [x] `nix-build -A documentation-highlighter`
- [x] `nix-build -A zsh-clipboard`
- [x] `nix-build nixos/release.nix -A manualHTML.x86_64-linux`
- [x] `nix-build doc`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212336
base-commit: 51d4fcf02e0ce03a039296d43150dee465faa87c
