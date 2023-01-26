From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] wine: 7.x -> 8.x
Date: Thu, 26 Jan 2023 23:07:01 +0000
Message-ID: <212645.rc1088428553@nixpkgs.nixlore.dev>
In-Reply-To: <212645.rc1088414232@nixpkgs.nixlore.dev>
References: <212645@nixpkgs.nixlore.dev> <212645.rc1088414232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212645#discussion_r1088428553
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
> @@ -115,12 +115,12 @@ in rec {
> [...]
> -    sha256 = "sha256-UrukAnlfrr6eeVwFSEOWSVSfyMHbMT1o1tfXxow61xY=";
> +    version = "8.0";
> +    hash = "sha256-xjk3Eq1aatF+0rDK09cEbIQAhSWCm67Sz5JXlIESuUs=";
>      domain = "gitlab.collabora.com";
>      owner = "alf";
>      repo = "wine";
> -    rev = "1dc9821ef0b6109c74d0c95cd5418caf7f9feaf1";
> +    rev = "6677c044abb711f423fadfb61f2c9a37da6ff686";

The update script for wine-wayland, unlike the other update scripts, doesn't pay attention to major version because I couldn't think of a reasonable way for it to do so—the Git history in the Collabora repo is frequently and aggressively rewritten. The Wayland patches do seem to be added on top but also patches seem to be inserted into the middle of that sequence sometimes (I submitted one by email once and I think I had to go back at least several months in the patch history to confirm it landed) so I suspect the team maintaining that fork has a more complex process going on behind the scenes than simply rebasing periodically.

So yeah, the script just pulls HEAD, checks the version in the file, and makes that the new version number for wine-wayland hoping that everything else works out all right. This is not ideal, but wine-wayland is experimental anyway and it's probably good enough most of the time IMO.

2f80bd75... is what I'd expect at the current time, yup.
