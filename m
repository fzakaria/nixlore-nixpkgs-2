From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] organicmaps: init at 2021-05-15
Date: Sun, 16 May 2021 19:06:51 +0000
Message-ID: <123259.rc633126880@nixpkgs.nixlore.dev>
In-Reply-To: <123259.rc633112933@nixpkgs.nixlore.dev>
References: <123259@nixpkgs.nixlore.dev> <123259.rc633112933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123259#discussion_r633126880
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +, qtsvg
> +, libGLU
> +, zlib
> +}:
> +
> +mkDerivation rec {
> +  pname = "organicmaps";
> +  version = "2021-05-15";

The docs say:

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

And I think a prerelease is still a release, not a commit. There are other instances of this in nixpkgs (grep for "beta"). Is there a pre/suffix for prereleases?

I set mainProgram anyway since the executable is named OMaps.
