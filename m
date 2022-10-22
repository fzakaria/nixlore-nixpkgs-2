From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 22 Oct 2022 19:40:13 +0000
Message-ID: <177578.rc1002565889@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc1002525665@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc1002525665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1002565889
X-GitHub-Login: Rotaerk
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

In the case of `pkg_config_additions.patch`, I removed that because the file it was patching was different enough that the patch was irrelevant.  But in the case of `dont_clobber_environment.patch`, it was just because it was unclear what purpose this was serving.  I removed it with the intent of restoring it with additional explanatory comments if testing showed the need for it, but everything seemed to work fine without it.

I do see the original commit that added it indicates it was to "stop build process from looking in global directories", but I'm not sure what problem prompted that, because it builds just fine...

I'm happy to re-add the patch file, I would just want to have an understanding of what it's for before doing so.  (And I'd add comments explaining this reason for posterity.)
