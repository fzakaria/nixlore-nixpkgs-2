From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioextalign: init 1.5.1
Date: Mon, 10 Oct 2022 20:24:43 +0000
Message-ID: <186464.rc991617018@nixpkgs.nixlore.dev>
In-Reply-To: <186464.rc991337251@nixpkgs.nixlore.dev>
References: <186464@nixpkgs.nixlore.dev> <186464.rc991337251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186464#discussion_r991617018
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-Ext-Align/default.nix b/pkgs/development/perl-modules/Bio-Ext-Align/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +  patches = [ ./fprintf.patch ];
> +  # PREFIX is important
> +  configurePhase = ''
> +    cd Bio/Ext/Align
> +    perl -pi -e"s|(cd libs.+)CFLAGS=\\\'|\$1CFLAGS=\\\'-fPIC |" Makefile.PL
> +    perl Makefile.PL PREFIX=$out INSTALLDIRS=site
> +    '';

You're right. It should be noted that the whole repo has 2 packages and only one is installed. So we have to `cd` in the proper directory.

This raised an issues with testing later on. Test requires a Perl module in the same repository but in a different place (`dpAlign.pm`). I've chosen to work around the issue by skipping tests as I could not make test work (and I tried !). As it's an archived package, I guess it's OK ?
