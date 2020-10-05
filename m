From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/installer: use the configured nix package for nixos-install
Date: Mon, 05 Oct 2020 09:50:25 +0000
Message-ID: <99615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99615
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The current state lead to having two version of Nix in each system
closure unless someone defaulted to `nixUnstable`. We should probably
only pick the package that is actually desired by the user.

If someone needs an exotic installer with `nixUnstable` then they should
probably build an image with it for their exotic use case.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - all the installer tests succeeded

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99615
base-commit: e0c48efc170866a8889b6b758aac10e6d04a4d9b
