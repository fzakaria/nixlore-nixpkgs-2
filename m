From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Thu, 14 Sep 2023 08:19:26 +0000
Message-ID: <253218.rc1325564549@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1325528366@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1325528366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1325564549
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -37,28 +59,38 @@ symlinkJoin {
> [...]
> +    if [ -n "$WAYLAND_DISPLAY" ]; then
> +      export LD_LIBRARY_PATH=${lib.getLib glfw-wayland-minecraft}/lib:"$LD_LIBRARY_PATH"
> +    fi
> +  '';
> +
>    postBuild = ''
> +    ${lib.optionalString waylandSupport ''
> +      qtWrapperArgs+=(--run "$waylandPreExec")

That is covered in previous discussion.
I strongly encourage you to read all of it.
