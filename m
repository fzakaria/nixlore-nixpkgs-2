From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Mon, 04 Sep 2023 08:51:43 +0000
Message-ID: <253218.c1704870133@nixpkgs.nixlore.dev>
In-Reply-To: <253218@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#issuecomment-1704870133
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This significantly increases the complexity of this derivation, while users can always do `pkgs.prismlauncher.override {glfw = pkgs.some-other-glfw; }`

The check of `$XDG_CURRENT_SESSION` needs to be and *should* be done at runtime, just like `$NIXOS_OZONE_WL`. This means that for the people who switch between X11 and Wayland, PrismLauncher will find the correct `glfw` to use automatically.

More people than you think use both display servers. I am doing this because GTNH with *lwjgl3ify* and Java 17/18/19/20 doesn't start on Wayland.

> You could also just use the shell-based wrapper and set the flags [...]

Unless PrismLauncher has a flag for setting the path used by `dlopen` when it goes through `MangoHud::findLibrary`, that can't happen. `LD_LIBRARY_PATH` must be set to include a path to `libglfw.so` before the program is executed by the wrapper.

I already tried to use regular `makeWrapper`, and it did not work. The values of `--prefix`, `--suffix`, `--set`, etc. are all sanitized, and no amount of escaping would make it work. I'm sure you could find a loophole, but this is definitely better. I've been trying to do it your way the entire day, and ended up giving up and doing this in all of 20 minutes.

If you can figure out how to use `wrapProgram`'s `--suffix` (or another function from `make-wrapper.sh`) to get a literal expansion into the generated wrapper code, please please please tell me. I've been trying so hard, for so long, for so many packages.

> Unpatched `glfw-wayland` usually causes issues with Minecraft, which is why there is a [`glfw-wayland-minecraft`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glfw/3.x-wayland-minecraft.nix?rgh-link-date=2023-09-04T07%3A48%3A41Z) package that's specifically patched to work with Minecraft

I'll definitely update this in the derivation then, thank you for letting me know.

---

From Discord:

> the C-based wrapper is preferable, as it's quicker at runtime
> No need to load a full shell just to bootstrap a native application

You're talking about a matter of a couple dozen milliseconds. It's not worth it.

Think about how the majority of packages here use `makeWrapper` instead of `makeBinaryWrapper`.

The binary wrapper does have a useful comment explaining the arguments that created the wrapper, but that's just not good enough. Besides, it won't work because you can't truly *script* the binary wrapper, which is necessary for checking `$XDG_CURRENT_SESSION` at runtime.
