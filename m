From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Mon, 04 Sep 2023 07:48:41 +0000
Message-ID: <253218.r1608944308@nixpkgs.nixlore.dev>
In-Reply-To: <253218@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#pullrequestreview-1608944308
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am not sure if we want this.

- This significantly increases the complexity of this derivation, while users can always do `pkgs.prismlauncher.override {glfw = pkgs.some-other-glfw; }`

- You could also just use the shell-based wrapper and set the flags similar to this package: https://github.com/NixOS/nixpkgs/blob/84e8b009ee98ece64d6faa9fbde9c88584d4a08e/pkgs/applications/networking/instant-messengers/discord/linux.nix#L108

- Unpatched `glfw-wayland` usually causes issues with Minecraft, which is why there is a [`glfw-wayland-minecraft`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glfw/3.x-wayland-minecraft.nix) package that's specifically patched to work with Minecraft
