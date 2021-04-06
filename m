From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mftrace: init at 1.2.20
Date: Tue, 06 Apr 2021 14:25:25 +0000
Message-ID: <118660.rc607898384@nixpkgs.nixlore.dev>
In-Reply-To: <118660.patch.69fefe9d376d@nixpkgs.nixlore.dev>
References: <118660@nixpkgs.nixlore.dev> <118660.patch.69fefe9d376d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118660#discussion_r607898384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/mftrace/default.nix b/pkgs/tools/typesetting/tex/mftrace/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  #   kpsewich, mf (metafont), t1asm, mktextfm
> +  # - one of potrace (preferred), autotrace
> +  # - one of fontforge (preferred), ghostscript
> +  extraBuildInputs = [ fontforge potrace ];
> +
> +  preConfigure = ''
> +    autoconf
> +  '';

We should probably use autoreconfHook here to prevent issues when updating autoconf etc.
