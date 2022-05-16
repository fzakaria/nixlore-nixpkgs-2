From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mandoc ignores man pages in ~/.nix-profile
Date: Mon, 16 May 2022 12:43:44 +0000
Message-ID: <173261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173261
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed out by @vcunat in https://github.com/NixOS/nixpkgs/issues/139333#issuecomment-1127369195, mandoc's `man(1)` currently doesn't search the user's man pages installed in `$HOME/.nix-profile` if set up using the NixOS module.

To fix this, we'll need to somehow extend the man search path in the nix profile setup code. Currently we only set the system wide man path using `/etc/man.conf`, the users directories could probably be added via `MANPATH`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173261
