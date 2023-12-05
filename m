From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prismlauncher: add withWaylandGLFW override
Date: Tue, 05 Dec 2023 03:35:21 +0000
Message-ID: <259122.rc1414831752@nixpkgs.nixlore.dev>
In-Reply-To: <259122.rc1414735624@nixpkgs.nixlore.dev>
References: <259122@nixpkgs.nixlore.dev> <259122.rc1414735624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259122#discussion_r1414831752
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -24,44 +28,73 @@
> [...]
>  
>    buildInputs = [
>      qtbase
>      qtsvg
>    ]
>    ++ lib.optional (lib.versionAtLeast qtbase.version "6" && stdenv.isLinux) qtwayland;
>  
> +  waylandPreExec = ''

It's this needed specifically for this derivation? I haven't seen `env` used explicitly in many other packages. Could you please elaborate why you think this is important?
