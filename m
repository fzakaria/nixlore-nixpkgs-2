From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-export-templates: strip export template file
Date: Sat, 17 Sep 2022 19:13:47 +0000
Message-ID: <170472.rc973618833@nixpkgs.nixlore.dev>
In-Reply-To: <170472.patch.cb2e69963b67@nixpkgs.nixlore.dev>
References: <170472@nixpkgs.nixlore.dev> <170472.patch.cb2e69963b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170472#discussion_r973618833
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/export-templates.nix b/pkgs/development/tools/godot/export-templates.nix
> @@ -10,6 +10,16 @@ godot.overrideAttrs (oldAttrs: rec {
> [...]
> +    ${oldAttrs.postFixup or ""}
> +
> +    # https://docs.godotengine.org/en/stable/development/compiling/optimizing_for_size.html
> +    # Stripping reduces the template size from around 500MB to 40MB for Linux.
> +    # This also impacts the size of the exported games.
> +    # This is done explicitly here because mkDerivation does not automatically
> +    # strip binaries in the template directory.
> +    strip $out/share/godot/templates/*/*

I think setting `stripAllList = (oldAttrs.stripAllList or [ ]) ++ [ "share/godot/templates" ]` would produce the same result.
