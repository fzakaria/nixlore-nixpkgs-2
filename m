From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of cross-compilation to Knuth's MMIX
Date: Wed, 04 Nov 2020 16:00:41 +0000
Message-ID: <102766.rc517451363@nixpkgs.nixlore.dev>
In-Reply-To: <102766.rc517445439@nixpkgs.nixlore.dev>
References: <102766@nixpkgs.nixlore.dev> <102766.rc517445439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102766#discussion_r517451363
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mmixware/default.nix b/pkgs/development/tools/mmixware/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, fetchurl, tetex }:
> +
> +stdenv.mkDerivation {
> +  name = "mmixware";
> +
> +  src = fetchurl {
> +    url = "https://www-cs-faculty.stanford.edu/~knuth/programs/mmix.tar.gz";

Knuth's [MMIX page](https://www-cs-faculty.stanford.edu/~knuth/mmix-news.html) says that ownership of the program has moved [here](http://www.mmix.cs.hm.edu/). The new page links to [a GitLab repo](https://gitlab.lrz.de/mmix/mmixware/), which has tag `version-1.0.0` for Knuth's original 2011 version.

I wonder if we should use the latest commit instead since many fixes have been made since the 2011 version.
