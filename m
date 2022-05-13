From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Fri, 13 May 2022 13:07:41 +0000
Message-ID: <172136.rc872382257@nixpkgs.nixlore.dev>
In-Reply-To: <172136.patch.df3b41bb2ee7@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.patch.df3b41bb2ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r872382257
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
> @@ -0,0 +1,192 @@
> [...]
> +  # This is primarily an IO bound build; there's little benefit to building remotely
> +  preferLocalBuild = true;
> +
> +  # All binaries are already stripped
> +  dontStrip = true;
> +
> +  # NOTE: Some deps are still not found; ignore for now
> +  autoPatchelfIgnoreMissingDeps = true;

Maybe I've missed the discussion, but which deps these are? ~~I'm asking in case it's `/run/opengl-driver/lib`, because then this can be handled in a nicer manner~~ EDIT: my conjecture was wrong, but the question stands I guess
