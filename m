From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prismlauncher: add withWaylandGLFW override
Date: Tue, 05 Dec 2023 01:30:16 +0000
Message-ID: <259122.rc1414735624@nixpkgs.nixlore.dev>
In-Reply-To: <259122.patch.9175b939c1d3@nixpkgs.nixlore.dev>
References: <259122@nixpkgs.nixlore.dev> <259122.patch.9175b939c1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259122#discussion_r1414735624
X-GitHub-Login: wegank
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

```suggestion
  env.waylandPreExec = ''
```

To ensure that this appears in the environment with __structuredAttrs enabled.
