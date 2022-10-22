From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 22 Oct 2022 16:29:08 +0000
Message-ID: <177578.rc1002525484@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1152054570@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1152054570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1002525484
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,108 +1,136 @@
> [...]
> +  sconsFlags = [
> +    "platform=${self.buildPlatform}"
> +    "tools=${lib.boolToString self.shouldBuildTools}"
> +    "target=${self.buildTarget}"
> +    "bits=64"
> +    "touch=true"
> +    "pulseaudio=true"
> +    "udev=true"

Not sure about touch (looks like it's [enabled by default](https://github.com/godotengine/godot/blob/276ab5be07752582b4341c33fb8f53a7887af87a/platform/linuxbsd/detect.py#L52) anyways?), but maybe these should be behind flags? Not really sure, especially since maybe headless doesn't require X11.
