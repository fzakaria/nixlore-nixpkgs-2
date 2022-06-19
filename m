From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sun, 19 Jun 2022 23:14:38 +0000
Message-ID: <177578.rc901169891@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901156755@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901156755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901169891
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -19,30 +19,48 @@
> [...]
> +    sconsFlagSet = {
> +      target = "release_debug";
> +      platform = "x11";
> +      tools = true;
> +      touch = libXi != null;
> +      pulseaudio = false;
> +      udev = true;
> +    };

This is in passthru rather than outside of it because it's not directly used within the phases.  Instead it is an overridable attrset from which the `sconsFlags` string is generated, and that string is consumed by the scons phases.
