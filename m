From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] survex: init at 1.2.44
Date: Wed, 09 Jun 2021 17:15:15 +0000
Message-ID: <126145.rc648513193@nixpkgs.nixlore.dev>
In-Reply-To: <126145.rc648489868@nixpkgs.nixlore.dev>
References: <126145@nixpkgs.nixlore.dev> <126145.rc648489868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126145#discussion_r648513193
X-GitHub-Login: OPNA2608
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

If I remove those 6 lines again:

![Screenshot_macOS_2021-06-09_19:14:27](https://user-images.githubusercontent.com/23431373/121399708-fd5c7f00-c956-11eb-9e49-1e80ad79e44d.png)
