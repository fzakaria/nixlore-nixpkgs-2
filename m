From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioextalign: init 1.5.1
Date: Mon, 10 Oct 2022 14:14:05 +0000
Message-ID: <186464.rc991337251@nixpkgs.nixlore.dev>
In-Reply-To: <186464.patch.02ff423121c4@nixpkgs.nixlore.dev>
References: <186464@nixpkgs.nixlore.dev> <186464.patch.02ff423121c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186464#discussion_r991337251
X-GitHub-Login: SuperSandro2000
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

```suggestion
  configurePhase = ''
    cd Bio/Ext/Align
    perl -pi -e"s|(cd libs.+)CFLAGS=\\\'|\$1CFLAGS=\\\'-fPIC |" Makefile.PL
    perl Makefile.PL PREFIX=$out INSTALLDIRS=site
  '';
```
Why are we not using the default perl phasesm variable to extend them or pre/postConfigure? Same for buildPhase and installPhase.
