From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4: provide better version information
Date: Wed, 15 Feb 2023 12:08:30 +0000
Message-ID: <215829.rc1107042434@nixpkgs.nixlore.dev>
In-Reply-To: <215829.patch.f37c9c60d2c8@nixpkgs.nixlore.dev>
References: <215829@nixpkgs.nixlore.dev> <215829.patch.f37c9c60d2c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215829#discussion_r1107042434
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

I’m now realizing that `BUILD_NAME` should probably changed to `nixpkgs`. I haven’t tried it, but I’m assuming that you can use `godot_4` on macOS or a Linux distro other than NixOS.
