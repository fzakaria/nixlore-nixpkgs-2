From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa: failed to load iris driver due to glibc
Date: Thu, 11 May 2023 19:46:37 +0000
Message-ID: <216361.c1544582476@nixpkgs.nixlore.dev>
In-Reply-To: <216361@nixpkgs.nixlore.dev>
References: <216361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216361#issuecomment-1544582476
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as an additional "workaround" (for posterity):

When I needed an unstable `wlroots` lib to solve [this issue](https://github.com/hyprwm/Hyprland/issues/2213), I started by just setting `hardware.opengl.package = unstable.mesa.drivers` and using an unstable kernel with `amdgpu` (on an otherwise mostly "stable" system).

I thought I had gotten away with any issues after additionally getting `alacritty` also from unstable, but found additional indirect dependencies of packages not working later.

My (temporary) solution now is overlaying all opengl related deps from `nixpkgs-unstable` onto `nixpkgs` (stable), at the (significant!) cost of having to compile a large part of my installation (due to deviations from binary caches) for every `nixos-rebuild`.

```nix
{
	nixpkgs.overlays = [
		(_: _: { # !!! overlay to force full deps on unstable opengl
			mesa = unstable.mesa;
			intel-media-driver = unstable.intel-media-driver;
			vaapiIntel = unstable.vaapiIntel;
			vaapiVdpau = unstable.vaapiVdpau;
			libvdpau-va-gl = unstable.libvdpau-va-gl;
			virglrenderer = unstable.virglrenderer;
			xdg-desktop-portal-wlr = unstable.xdg-desktop-portal-wlr;
			qemu = unstable.qemu;
		})
	];

	hardware.opengl = {
		enable = true;
		# package = mesa.drivers;
		driSupport = true; # for wine with openGL
		driSupport32Bit = true; # for wine with openGL
		extraPackages = with pkgs; [
			intel-media-driver # LIBVA_DRIVER_NAME=iHD
			vaapiIntel         # LIBVA_DRIVER_NAME=i965 (older but works better for Firefox/Chromium)
			vaapiVdpau
			libvdpau-va-gl
		];
	};
}
```

### EDIT

It appears the (time) cost of the compiling is so high (you also need to recompile things like `openoffice` and `wine` (the latter seems obvious in hindsight)), that I'd say in most cases it isn't worth it and would warrant accepting either everything unstable or "most" stable (at least keep `opengl` as the lowest common denominator and avoid using packages that require more recent versions of it)
