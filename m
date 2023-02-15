From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4: provide better version information
Date: Wed, 15 Feb 2023 13:20:30 +0000
Message-ID: <215829.rc1107116826@nixpkgs.nixlore.dev>
In-Reply-To: <215829.rc1107042434@nixpkgs.nixlore.dev>
References: <215829@nixpkgs.nixlore.dev> <215829.rc1107042434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215829#discussion_r1107116826
X-GitHub-Login: Garmelon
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

[Firefox calls itself `Mozilla Firefox for NixOS` as well][0], but I'm not sure how applicable that is here.

Personally, I like `nixos` better than `nixpkgs` because it feels more consistent with other distribution's packages of godot (gentoo uses `gentoo`, [arch uses `arch_linux`][1]). Even if you're using it on a different platform, you're using the version of Godot packaged for NixOS.

[0]: https://github.com/NixOS/nixpkgs/blob/ef0f472c013c78bbba478238d722ab55f78e22dc/pkgs/applications/networking/browsers/firefox/common.nix#L181
[1]: https://github.com/archlinux/svntogit-community/blob/425024396a3965a2c69fdde81611ddf05ca8583a/trunk/PKGBUILD#L41
