From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update unstable version naming conventions
Date: Fri, 22 Jan 2021 22:50:13 +0000
Message-ID: <100833.c765730102@nixpkgs.nixlore.dev>
In-Reply-To: <100833@nixpkgs.nixlore.dev>
References: <100833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-765730102
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea to have `variant` in addition to `pname` and `version`.

And in case of a package that has no stable version or the stable version is too old, use `variant = "snapshot";`. It is not necessary "unstable".

When `variant` is not present, a package is considered stable. `variant = "unstable";` or `variant = "full";` can be used to separate a package from it's default stable version. We should standardize these options and document them! Then repology can just ignore them and group our package with the other versions.

Some current edge cases:

- `pname = "ghdl-${backend}";` (where `backend` can be "mcode" or "llvm") -> repology recognizes both as packages, so it's OK
- `name = "asus-wmi-sensors-${version}-${kernel.version}";` -> `variant` could be `linux-${kernel.version}`
- `name = "gitlab${lib.optionalString gitlabEnterprise "-ee"}-${version}";` -> can be `variant`
- `name = "VirtualBox-GuestAdditions-${version}-${kernel.version}"` -> `variant` could be `linux-${kernel.version}`
- `name = "gimp-plugin-${name}";` -> i guess that's ok. make it `pname`. Fedora uses `gimp-${name}-plugin`
- `name = "${pname}${if withGnome then "-gnome" else ""}-${version}";` -> seem fine

Do you see any case where `variant` would not work?

The string that represents a package in nix-env could be considered a display name that is only meant for a user to read, not used in any technical way. It can be `name = "${pname}-${variant}-${version}";` while in case `variant` is empty, also the `-` is removed. Nix should use proper metadata when available and should differentiate between `pname` and `version`. This should only be an implementation detail that can be changed at any time without breaking anything, like the presentation of the version in the about dialog of a GUI software.

To be compatible with previous nixpkgs versions (that is a feature after all), we can have additional functions to handle it. That is an additional burden, but it's the price for compatibility when we want to move forward at the same time.

@edolstra what do you think about the idea to keep the old name handling code around in Nix to handle old nixpkgs versions? would that solve any compatibility problems you see?
