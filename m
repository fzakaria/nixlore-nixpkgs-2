From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wlroots_0_16: init at 0.16
Date: Wed, 16 Nov 2022 22:51:58 +0000
Message-ID: <201453.rc1024583812@nixpkgs.nixlore.dev>
In-Reply-To: <201453.patch.c1ca692b06df@nixpkgs.nixlore.dev>
References: <201453@nixpkgs.nixlore.dev> <201453.patch.c1ca692b06df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201453#discussion_r1024583812
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +  wlroots_0_16 = generic {
> +    version = "0.16.0";
> +    hash = "sha256-k7BFx1xvvsdCXNWX0XeZYwv8H/myk4p42i2Y6vjILqM=";
> +    extraBuildInputs = [ vulkan-loader ];
> +    extraNativeBuildInputs = [ glslang ];
> +    extraPatch = ''
> +      substituteInPlace backend/drm/meson.build \
> +        --replace /usr/share/hwdata/ ${hwdata}/share/hwdata/

This is something that should be avoidable IMO. It's fine for this PR but would you mind trying to send a generic solution upstream (if there isn't already a PR)? If not I could also try to figure something out.
