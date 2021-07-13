From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: 2.3.56.5 -> 2.3.56.8
Date: Tue, 13 Jul 2021 05:58:44 +0000
Message-ID: <130028.rc668449391@nixpkgs.nixlore.dev>
In-Reply-To: <130028.patch.c879a416bbcf@nixpkgs.nixlore.dev>
References: <130028@nixpkgs.nixlore.dev> <130028.patch.c879a416bbcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130028#discussion_r668449391
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -10,17 +10,19 @@ let
> [...]
> +      sha256 = "sha256-W+0lbwWoaqaKqUWyFdETi6F/5dMfad+aUhNohG7O+Mg=";
>        rev = version;
>        fetchSubmodules = true;
>      };
>  
>      # We don't need PS overrides anymore, and gcode-viewer is embedded in the binary.
>      postInstall = null;
> +    dontStrip = true;

why is stripping preferable?

If you want to make "easy" to enable debugging, I would just create an option to enable it. But we shouldn't really be distributing debug builds for official releases
