From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moodle-dl: init at 2.1.2.5
Date: Wed, 31 Mar 2021 05:35:06 +0000
Message-ID: <118087.rc604605868@nixpkgs.nixlore.dev>
In-Reply-To: <118087.rc604515884@nixpkgs.nixlore.dev>
References: <118087@nixpkgs.nixlore.dev> <118087.rc604515884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118087#discussion_r604605868
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/moodle-dl/default.nix b/pkgs/tools/networking/moodle-dl/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "1gc4037dwyi48h4vi0bam23rr7pfyn6jrz334radz0r6rk94y8lz";
> +  };
> +
> +  patches = [
> +    # nixpkgs doesn't have version 2.0.1, so we use 2.0.0
> +    ./readchar-version.patch

Updating readchar to 2.0.1 is nontrivial, because the 2.0.1 tag wasn't published to GitHub by its author. Thus we cannot pull the package from GitHub. PyPI would, I suppost, work, but in readchar's package file it says `Don't use wheels on PyPI`. So I guess I shouldn't get it from there.
