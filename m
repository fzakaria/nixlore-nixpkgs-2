From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 17:43:35 +0000
Message-ID: <189539.rc962185141@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962088704@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962088704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962185141
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4112,7 +4112,9 @@ with pkgs;
>  
>    jellyfin-mpv-shim = python3Packages.callPackage ../applications/video/jellyfin-mpv-shim { };
>  
> -  jellyfin-web = callPackage ../servers/jellyfin/web.nix { };
> +  jellyfin-web = callPackage ../servers/jellyfin/web.nix {
> +    buildNpmPackage = buildNpmPackage.override { nodejs = nodejs-14_x; };

~~I'm confused -- what do you mean by this, where would that attribute be located? Can you provide an example of what that API would look like?~~

Ah, I see what you mean -- define the Node copy used in the arguments to the builder. My only issue with that is that we don't do it for any other language, see `rustPlatform` and `buildGo117Module`. We should probably strive for consistency with other languages, in this case. How about at least defining aliases like `buildNpmPackageNode14` (I can't come up with any clear naming, but you get what I mean), so overrides for common cases don't have to be done manually?
