From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Mon, 04 Sep 2023 19:39:36 +0000
Message-ID: <253218.c1705649731@nixpkgs.nixlore.dev>
In-Reply-To: <253218@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#issuecomment-1705649731
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just to preface this: i agree with most of what scrumplex said. this adds a massive amount of complexity to the derivation - for what's in my opinion, little benefit

> The check of $XDG_CURRENT_SESSION needs to be and should be done at runtime, just like $NIXOS_OZONE_WL. This means that for the people who switch between X11 and Wayland, PrismLauncher will find the correct glfw to use automatically.

i think this is the first issue. checking `XDG_CURRENT_SESSION` shouldn't be "needed" in any way, as unlike the flags used by `NIXOS_OZONE_WL`, `glfw-wayland-minecraft` is a unofficial, community made patch that can have [game breaking issues](https://github.com/NixOS/nixpkgs/pull/243950#issuecomment-1638743704), and is far from supported by either mojang or upstream. we shouldn't be giving all wayland users a higher chance of instability by default, especially when the bundled and regular native version of glfw can run minecraft just fine under xwayland

now that's out of the way, i can see the point in wanting the ability to do this easily - options are awesome after all! however, i think this is the very wrong way to go about it. 

> If you can figure out how to use wrapProgram's --suffix (or another function from make-wrapper.sh) to get a literal expansion into the generated wrapper code, please please please tell me. I've been trying so hard, for so long, for so many packages.

it's not exactly what you said, but i've made a commit [here](https://github.com/getchoo/nixpkgs/commit/f7de14b8dd9a4bb4f2b4b69d7a36ff0bc17449d1) implementing a much simpler solution, without moving away from `wrapQtAppsHook`. this works as expected with both the nixpkgs version of prism and the one from our upstream flake

besides this approach being more streamlined, i think it's also a good compromise for the previous discussion about the binary and script wrappers. script wrappers for qt [have been known to cause fairly measurable latency](https://github.com/NixOS/nixpkgs/pull/225881) like scrumplex said, but in this case, they are really the only option (though this could change in the future, see [this](https://github.com/NixOS/nixpkgs/issues/172583) issue). this is definitely an issue, but assuming that `waylandSupport` - and thus a script wrapper - is *not* a default, i think it's an ok tradeoff.
