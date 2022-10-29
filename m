From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 29 Oct 2022 01:27:24 +0000
Message-ID: <177578.rc1008602981@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc1002525484@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc1002525484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1008602981
X-GitHub-Login: Rotaerk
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

I just removed these three lines.  `"blah=false"`can always be appended in an overrideAttrs if needed.  Flag attributes can be added in the future to control these if it turns out there's good reason to do so...
