From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 29 Dec 2022 02:26:47 +0000
Message-ID: <177578.rc1058695356@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc1002525665@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc1002525665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1058695356
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,108 +1,136 @@
> [...]
> -    libGLU
> -    zlib
> +    udev
>      yasm
> +    zlib
>    ];
>  
> -  patches = [ ./pkg_config_additions.patch ./dont_clobber_environment.patch ];

Hey, long time no see, hope all has been well.

I looked into this, and it looks like it is still required.

The lines that were patched out here were introduced in https://github.com/godotengine/godot/commit/b7ebd22314f72c1021bd75efd14583089027558f.

Essentially, a default environment is populated based on the OS, which includes global paths: https://github.com/SCons/scons/blob/79dcabc57575bc9001df32b31635ca8e4bf0fbf8/SCons/Platform/posix.py#L85-L115.

So, it makes sense to override them with the values from our environment, instead of appending to them as done in the original SCons file. In fact, I'd argue that we should probably override the environment entirely/get rid of it?

Let me know if that makes sense.
