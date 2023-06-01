From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wayfire plugins wrapper badly written
Date: Thu, 01 Jun 2023 04:51:32 +0000
Message-ID: <235325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235325
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wayfire plugins wrapper is not intuitive enough, and cannot easily load external plugins that users can package their own.

For example, this line is supposed to deal with standard xml paths for all plugins, instead of designating to `wf-shell` specially:
https://github.com/NixOS/nixpkgs/blob/5e871d8aa6f57cc8e0dc087d1c5013f6e212b4ce/pkgs/applications/window-managers/wayfire/wrapper.nix#L6

See [prehonor's config](https://github.com/prehonor/nixos/blob/master/nixpkgs-overlays/pkgs/applications/window-managers/wayfire/wrapper.nix) mentioned in https://github.com/NixOS/nixpkgs/issues/177708 for a possible correct solution.

Also, `applications.nix`, `wrapper.nix` and `plugins.nix` should be placed together so that their behavior can be seen more intuitively. These files expose functions to each other, making it harder to read.

@alyssais @roberth

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235325
