From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marwaita: init at 2020-07-01
Date: Thu, 09 Jul 2020 20:16:46 +0000
Message-ID: <92336.rc452465407@nixpkgs.nixlore.dev>
In-Reply-To: <92336.rc452058169@nixpkgs.nixlore.dev>
References: <92336@nixpkgs.nixlore.dev> <92336.rc452058169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92336#discussion_r452465407
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/marwaita/default.nix b/pkgs/data/themes/marwaita/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, gtk-engine-murrine
> +, gtk_engines
> +, librsvg
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "marwaita";
> +  version = "2020-07-01";

I don't really have a horse in this race, but the [guideline](https://nixos.org/nixpkgs/manual/#sec-package-naming) is pretty clear:

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

That is, `pname` should have an "-unstable" suffix. I can see at least one advantage: It makes it possible to distinguish between packages that actually name their releases after dates and packages without releases where we just decided to ship some commit.
