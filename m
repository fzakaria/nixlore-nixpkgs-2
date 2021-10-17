From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: propagate important meta attrs to FHSEnv wrapper
Date: Sun, 17 Oct 2021 12:06:56 +0000
Message-ID: <139004.rc730404621@nixpkgs.nixlore.dev>
In-Reply-To: <139004.rc715080922@nixpkgs.nixlore.dev>
References: <139004@nixpkgs.nixlore.dev> <139004.rc715080922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139004#discussion_r730404621
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/fhsenv.nix b/pkgs/applications/misc/lutris/fhsenv.nix
> @@ -121,4 +121,16 @@ in buildFHSUserEnv {
> [...]
> +      homepage
> +      description
> +      platforms
> +      license
> +      maintainers
> +      broken;
> +
> +    mainProgram = "lutris";

I know and the solution is `meta = lutris-unwrapped.meta // { mainProgram = "lutris"; }` but that puts a bunch of stuff into lutris' meta that doesn't belong there.
