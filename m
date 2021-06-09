From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] survex: init at 1.2.44
Date: Wed, 09 Jun 2021 16:42:53 +0000
Message-ID: <126145.rc648489868@nixpkgs.nixlore.dev>
In-Reply-To: <126145.patch.fb41ef3aaf69@nixpkgs.nixlore.dev>
References: <126145@nixpkgs.nixlore.dev> <126145.patch.fb41ef3aaf69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126145#discussion_r648489868
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/survex/default.nix b/pkgs/applications/misc/survex/default.nix
> @@ -14,34 +15,52 @@
> [...]
> -  postConfigure = ''
>      # substituteInPlace doc/Makefile --replace "docbook2man" "docbook2man --sgml" # Will be needed once sgmltools-lite is packaged.
> +    for perltool in './extract-msgs.pl' './gettexttomsg.pl' '$(srcdir)/gdtconvert' '$(srcdir)/gen_img2aven'; do
> +      substituteInPlace src/Makefile.am \
> +        --replace "$perltool" "${perlenv}/bin/perl $perltool"
> +    done
> +    substituteInPlace lib/Makefile.am \
> +      --replace '$(srcdir)/make-pixel-font' '${perlenv}/bin/perl $(srcdir)/make-pixel-font'

@OPNA2608 What exactly does this do differently? My solution seems to work, but this is much more complex. What is the benefit from the added complexity?
