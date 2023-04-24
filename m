From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcroots in nixos containers are broken
Date: Mon, 24 Apr 2023 11:20:32 +0000
Message-ID: <227941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227941
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- create a nixos container
- in the nixos container, build some derivation that is not in the nix store yet: `nix build nixpkgs#hello`
- nix-collect-garbage on the host

the result symlink now is invalid because the `hello` path has been garbage collected

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227941
