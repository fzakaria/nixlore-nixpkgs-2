From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] survex: init at 1.2.44
Date: Wed, 09 Jun 2021 16:53:55 +0000
Message-ID: <126145.rc648498162@nixpkgs.nixlore.dev>
In-Reply-To: <126145.rc648489868@nixpkgs.nixlore.dev>
References: <126145@nixpkgs.nixlore.dev> <126145.rc648489868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126145#discussion_r648498162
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

Oh, I wanted to leave a link to the issue but I forgot about it. Same problem as

> `# Fixes shebang -> wrapper problem on Darwin`

in unscii, relevant issue is #65351 (seems to apply to `perl.withPackages` too).

Those perl scripts don't execute properly on Darwin. The platform doesn't seem to like when a shebang for an executable file points to a shell script (like the wrapper that `perl.withPackages` produces so its perl binary can see the packages), so it tries to run those files with the regular shell instead. It's therefore necessary to manually call them with the perl interpreter so their shebangs don't get tried & ignored.
