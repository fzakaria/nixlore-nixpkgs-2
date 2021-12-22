From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Idea: add new `using` attribute for package declared override
Date: Wed, 22 Dec 2021 15:23:37 +0000
Message-ID: <151772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151772
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now there are multiple versions for some packages, also no strong naming rules
With `using` attribute we can solve some naming problems, packages over flood (as I see it), multiple version support etc.

There are already override attribute, but it's only overriding, while using `using` we can create predeclared some options.
And on `search.nixos.org` we can show package available options instead of big list of package renaming.

How, I think, `using` structure may look like for firefox package in draft:
NB: It's still very draft.

__default.nix__
```
{ .......... }:
use {
	usage = {
		version = mkOption {
			type = lib.types.enum [ "default", “esr”, “beta”, “nightly” ];
		};
		type = mkOption {
			type = lib.types.enum [ "default", “devedition” ]
		};
		binary = mkOption {
			default = false;
			type = bool;
		};
		wayland = mkOption {
			default = usage.global.wayland;
			type = bool;
		};
	};
}@use:
let
	result = import versions.nix { use.type, use.version, use.binary };
	version = result.version;
	sha256 = result.sha256;
	src = if use.binary
		then import binary.nix { inherit version sha256; }
		else import source.nix { inherit version sha256; };
in
#....
```
__versions.nix__
```
{ type, version, binary }:
let
	versions = {
		“default” = {
			“default” = {
				version = “96.1.0”;
				sha256 = “AAAA..AA”;
			};
			“esr” = {
				version = “91.5.0”;
				sha256 = “AAAA..AA”;
			};
			“beta” = {
				version = “97.0beta”;
				sha256 = “AAAA..AA”;
			};
			“nightly” = {
				version = “98.0a1”;
				sha256 = “AAAA..AA”;
			};
		};
		“devedition” = {
			“default” = {
				version = “96.1.0”;
				sha256 = “AAAA..AA”;
			};
		};
	};
	versions-bin = {
		“default” = {
			“default” = {
				version = “96.1.0”;
				sha256 = “AAAA..AA”;
			};
			“esr” = {
				version = “91.5.0”;
				sha256 = “AAAA..AA”;
			};
			“beta” = {
				version = “97.0beta”;
				sha256 = “AAAA..AA”;
			};
			“nightly” = {
				version = “98.0a1”;
				sha256 = “AAAA..AA”;
			};
		};
		“devedition” = {
			“default” = {
				version = “96.1.0”;
				sha256 = “AAAA..AA”;
			};
		};
	};
in
{
	version = if binary
		then versions-bin.type.version.version
		then versions.type.version.version;
	sha256 = if binary
		then versions-bin.type.version.sha256
		then versions.type.version.sha256;
}
```
__configuration.nix__
```
firefox.using {
	version = “esr”;
	binary = true;
	wayland = true;
}
```
How it can work:
1. linux kernel
	- Before `linuxKernel.kernels.linux_4_9`, `linuxKernel.kernels.linux_zen`
	- After `linuxKernel.kernels.using { version = “4.9”; }`, `linuxKernel.kernels.using { type = “zen”; }`
2. Firefox
	- Before `firefox`, `firefox-esr-wayland`, `firefox-beta-bin`, `firefox-devedition-bin`

		On search all available variants listed
![image](https://user-images.githubusercontent.com/43755002/147113881-7df35f9c-253b-4d2a-9c4f-48b36cc1fa94.png)

	- After
		`firefox` no changes per using default state
		```
		firefox.using {
			version = "esr"; # default - "latest" == latest stable, other variants: "94.0", "beta", "dev"
			wayland = true;
		}
		```
		```
		firefox.using {
			version = "beta";
			binary = true;
		}
		```
		```
		firefox.using {
			type = "devedition";
			binary = true;
		}
		```
		On search only `firefox` showing, with `using` options list `"version", "type", "wayland", "binary"` with on-click explanation
![image](https://user-images.githubusercontent.com/43755002/147115171-dda87638-ffbb-4ba7-bcc3-17c65da61f94.png)

3. Meson
	- Before `meson`, `meson_0_60`
	- After
		`meson.using { version = "0.57" }` - which eqivalent for latest version in `[0.57.0, 0.58.0)`
		`meson.using { version = "0.60" }`
4. ffmpeg
	- `ffmpeg`, `ffmpeg_3`, `ffmpeg-full`
	- `ffmpeg`
		`ffmpeg.using { version = "3" }`
		`ffmpeg.using { type = "full" # ["default", "full", "minimal", "selective"] }`
		Extra option:
		```
		ffmpeg.using {
			type = "selective"; # as idea only, not sure anyone really need this part
			extra = [
				alsa-lib 
				frei0r
				libmfx
			];
		}
		```
5. `libreoffice`: `version`: ["still", "fresh"], `qt`: bool
6. `thinderbird`: `binary`: bool
7. `xonotic`: `type`: ["sdl", "glx"]
8. etc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151772
