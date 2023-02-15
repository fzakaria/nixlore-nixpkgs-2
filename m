From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4: provide better version information
Date: Wed, 15 Feb 2023 14:49:09 +0000
Message-ID: <215829.rc1107225498@nixpkgs.nixlore.dev>
In-Reply-To: <215829.rc1107042434@nixpkgs.nixlore.dev>
References: <215829@nixpkgs.nixlore.dev> <215829.rc1107042434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215829#discussion_r1107225498
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/4/default.nix b/pkgs/development/tools/godot/4/default.nix
> @@ -86,6 +87,33 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  # Set the build name which is part of the version. In official downloads, this
> +  # is set to 'official'. On gentoo, it is set to 'gentoo'. When not specified
> +  # explicitly, it is set to 'custom_build'.
> +  #
> +  # See also 'methods.py' in the Godot repo and 'build' in
> +  # https://docs.godotengine.org/en/latest/classes/class_engine.html#class-engine-method-get-version-info
> +  BUILD_NAME = "nixos";

> [Firefox calls itself `Mozilla Firefox for NixOS` as well](https://github.com/NixOS/nixpkgs/blob/ef0f472c013c78bbba478238d722ab55f78e22dc/pkgs/applications/networking/browsers/firefox/common.nix#L181), but I'm not sure how applicable that is here.

I think that it’s definitely applicable, but I would argue that Firefox should call it self “Mozilla Firefox (nixpkgs)” or something similar.

> Personally, I like `nixos` better than `nixpkgs` because it feels more consistent with other distribution's packages of godot (gentoo uses `gentoo`, [arch uses `arch_linux`](https://github.com/archlinux/svntogit-community/blob/425024396a3965a2c69fdde81611ddf05ca8583a/trunk/PKGBUILD#L41)).

True, but [the Flathub version of Godot uses `flathub`](https://github.com/flathub/org.godotengine.Godot/blob/b288bc9071204e6234294b5d0362768f22eb2835/org.godotengine.Godot.yaml#L20).

> Even if you're using it on a different platform, you're using the version of Godot packaged for NixOS.

I guess it depends on how you view the nature of Nixpkgs. Generally, package repositories fall into one of three categories:

1. Main repos for a given distro. What makes each distro unique is that each distro uses different main repos (and, potentially, different packages managers).
2. Distro specific add-on repos (stuff like [the AUR](https://aur.archlinux.org/), [PPAs](https://launchpad.net/ubuntu/+ppas) and repos created by [the openSUSE Build Service](https://build.opensuse.org/)).
3. Multi-platform add-on repos (stuff like [Flathub](https://flathub.org), [the Snap Store](https://snapcraft.io/store) or a [Zero Install](https://0install.net/) repo).

The Arch and Gentoo repos clearly fall into category 1, so I think that it makes sense for them to use `arch_linux` and `gentoo` as identifiers. Flathub clearly falls into category 3, so I think that it makes sense for it to use `flathub` as an identifier. Nixpkgs falls into both categories 1 and 3, but I still view nixpkgs as being “packages for Nix” rather than “packages for NixOS” (I mean, it’s named “nixpkgs”, not “nixospkgs”).

That being said, if you still would prefer keeping it as `nixos`, then doing so shouldn’t prevent this PR from being merged.
