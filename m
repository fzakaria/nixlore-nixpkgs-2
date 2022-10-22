From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 22 Oct 2022 19:26:03 +0000
Message-ID: <177578.rc1002563367@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc1002525011@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc1002525011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1002563367
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,108 +1,136 @@
> [...]
> +  buildTarget = "release_debug";
>  
> -  outputs = [ "out" "dev" "man" ];
> +  sconsFlags = [
> +    "platform=${self.buildPlatform}"
> +    "tools=${lib.boolToString self.shouldBuildTools}"
> +    "target=${self.buildTarget}"
> +    "bits=64"

Yeah, the godot derivations were 64-bit-only before I made any changes.  I decided not to change this because I don't have a 32-bit machine to test it on.  But I'll make the change you suggest, because even if it's not enough, it shouldn't hurt.
