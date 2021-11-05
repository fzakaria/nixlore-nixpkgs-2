From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: build reproducibly
Date: Fri, 05 Nov 2021 16:42:08 +0000
Message-ID: <142942.rc743819356@nixpkgs.nixlore.dev>
In-Reply-To: <142942.patch.f7cfc8f31993@nixpkgs.nixlore.dev>
References: <142942@nixpkgs.nixlore.dev> <142942.patch.f7cfc8f31993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142942#discussion_r743819356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -101,8 +101,21 @@ let
> [...]
> +        # perl includes the build date, the uname of the build system and the
> +        # username of the build user in some files.
> +        # We override these to make it build deterministically.
> +        # Very much inspired by what Debian did for reproducibility: https://salsa.debian.org/perl-team/interpreter/perl/blob/debian-5.26/debian/config.over
> +        # other distro solutions
> +        # https://github.com/bmwiedemann/openSUSE/blob/master/packages/p/perl/perl-reproducible.patch
> +        # https://github.com/archlinux/svntogit-packages/blob/packages/perl/trunk/config.over
> +        # A ticket has been opened upstream to possibly clean some of this up: https://rt.perl.org/Public/Bug/Display.html?id=133452

I think if we move this before the preConfigure we can change it in the future without triggering a rebuild. Maybe this is a good thing for such a long comment? I am not sure.
