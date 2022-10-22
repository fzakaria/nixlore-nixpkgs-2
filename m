From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 22 Oct 2022 16:42:12 +0000
Message-ID: <177578.rc1002530161@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1152054570@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1152054570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1002530161
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,108 +1,136 @@
> [...]
> -  '';
> +  buildDescription = "x11 tools";
> +  buildPlatform = "x11";
> +  shouldBuildTools = true;
> +  buildTarget = "release_debug";
>  
> -  outputs = [ "out" "dev" "man" ];
> +  sconsFlags = [

Per the docs:
> If you are compiling Godot with GCC, you can make the binary even smaller and faster by adding the SCons option `use_lto=yes`.

Perhaps we add that flag, but only if the build target is `release_debug` (to avoid adding it for the debug servers)?
