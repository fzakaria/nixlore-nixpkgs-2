From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: add possibility to add command Line arguments
Date: Tue, 18 May 2021 16:18:53 +0000
Message-ID: <118360.c843318240@nixpkgs.nixlore.dev>
In-Reply-To: <118360@nixpkgs.nixlore.dev>
References: <118360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118360#issuecomment-843318240
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For testing, you just need to ensure that a wayland compositor (any wayland compositor, I suggest sway as it's easy to install and launch, just one option) is running and VSCode (or whatever you want to test) successfully launches with `WAYLAND_DISPLAY` set and `DISPLAY` unset.

Additionally, you CAN launch Sway inside of an X server - you'll need to manage some variables manually but it is possible, as Sway can be launched with an X11 backend instead of a DRM one. It'll look like a window on your desktop with a second desktop, kinda like a remote desktop, but locally.

Essentially:
1. Have `nixpkgs#sway` installed on the test VM
2. Launch `sway` in context of an X server
3. `WAYLAND_DISPLAY=wayland-1 DISPLAY= vscode --ozone-platform=wayland --whatever-else-you-need-to-use-ozone`
4. If it successfully launches, the test passes. I suggest to try to take a screenshot to verify or try use `swaymsg` and `jq` to verify that a window appeared after, maybe, a minute or so: `SWAYSOCK=/run/user/$(id -u)/sway-ipc.$(id -u).$(pgrep sway).sock swaymsg -t get_tree | jq .nodes[1].nodes[0].nodes[0].name` (this gets the first screen's first workspace's first window and prints its name)
