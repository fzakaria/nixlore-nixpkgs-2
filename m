From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] survex: init at 1.2.44
Date: Tue, 08 Jun 2021 19:12:27 +0000
Message-ID: <126145.rc647724597@nixpkgs.nixlore.dev>
In-Reply-To: <126145.rc647273266@nixpkgs.nixlore.dev>
References: <126145@nixpkgs.nixlore.dev> <126145.rc647273266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126145#discussion_r647724597
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/survex/default.nix b/pkgs/applications/misc/survex/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # https://gitweb.gentoo.org/repo/gentoo.git/tree/app-text/sgmltools-lite/sgmltools-lite-3.0.3-r15.ebuild?id=0b8b716331049599ea3299981e3a9ea6e258c5e0
> +
> +  preConfigure = ''
> +    echo "" > doc/Makefile.am
> +  '';
> +
> +  postConfigure = ''
> +#    substituteInPlace doc/Makefile --replace "docbook2man" "docbook2man --sgml" # Will be needed once sgmltools-lite is packaged.

I think comments are fine, but comments that refer to unpackaged dependencies and possible problems with them are IMO kind of pointless unless you also plan to package that dependency eventually.

If you want to leave it in, then please fix the indentation at least.
