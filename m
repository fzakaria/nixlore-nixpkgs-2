From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mftrace: init at 1.2.20
Date: Wed, 07 Apr 2021 14:02:33 +0000
Message-ID: <118660.rc608684271@nixpkgs.nixlore.dev>
In-Reply-To: <118660.rc607898776@nixpkgs.nixlore.dev>
References: <118660@nixpkgs.nixlore.dev> <118660.rc607898776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118660#discussion_r608684271
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/mftrace/default.nix b/pkgs/tools/typesetting/tex/mftrace/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  # - one of fontforge (preferred), ghostscript
> +  extraBuildInputs = [ fontforge potrace ];
> +
> +  preConfigure = ''
> +    autoconf
> +  '';
> +
> +  postInstall = lib.optionalString (extraBuildInputs != [ ]) ''

I changed the mechanism so that the dependencies can be overridden via e.g. `fontforge = ghostscript` (the options are described in a comment). I have also made it `texlive.combine`-able.
