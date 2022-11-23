From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prismlauncher: Split into wrapped and unwrapped derivations
Date: Wed, 23 Nov 2022 15:26:23 +0000
Message-ID: <202545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202545
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's common to use custom builds of GLFW with Minecraft, for things like improved Wayland support.

At the moment, Prism Launcher is built and wrapped in a [single derivation](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/games/prismlauncher/default.nix). This means that overriding libraries such as GLFW, that aren't actually used in the build process but rather used by prebuilt copies of Minecraft at runtime, result in a binary cache miss - triggering local a rebuild of the entire launcher.

I propose that the wrapping pattern is implemented here, building the launch wrapper in a new derivation. This way, runtime dependencies can be changed without changing the hash of the launcher binary derivation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202545
