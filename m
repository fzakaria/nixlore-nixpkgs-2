From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mpvScripts.{blacklistExtensions, seekTo}: Init at unstable-2022-10-02
Date: Sun, 09 Apr 2023 19:38:08 +0000
Message-ID: <219349.rc1161331917@nixpkgs.nixlore.dev>
In-Reply-To: <219349.rc1161309511@nixpkgs.nixlore.dev>
References: <219349@nixpkgs.nixlore.dev> <219349.rc1161309511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219349#discussion_r1161331917
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/seek-to.nix b/pkgs/applications/video/mpv/scripts/seek-to.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +let src = fetchFromGitHub {
> +      owner = "occivink"; repo = "mpv-scripts";
> +      rev = "af360f332897dda907644480f785336bc93facf1";
> +      hash = "sha256-KdCrUkJpbxxqmyUHksVVc8KdMn8ivJeUA2eerFZfEE8=";
> +    };
> +    version = "unstable-2022-10-02";
> +in

> and then just callPackage ./occivik-generic.nix { scriptName = "bla"; } it in toplevel if it's really just the scriptName

Just the script name and description, yes.  The latter is what I didn't want to add to `all-packages.nix`, since almost nobody else did.

> the unionOfDisjoint in the other file: doing it like this is weird and I'm unsure if it's side-effect free (so do it in toplevel)

OK, replaced with `//`.

> or otherwise creating a scope like cinnamon does [...]with all the packages is fine by me. (that's how that usually gets handled)

I'm also fine making a scope if that's preferred.
Thanks a bunch for all the helpful feedback  <3
