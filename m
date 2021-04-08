From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mftrace: init at 1.2.20
Date: Thu, 08 Apr 2021 22:00:34 +0000
Message-ID: <118660.rc610144109@nixpkgs.nixlore.dev>
In-Reply-To: <118660.rc607898776@nixpkgs.nixlore.dev>
References: <118660@nixpkgs.nixlore.dev> <118660.rc607898776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118660#discussion_r610144109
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

Indeed, I noticed that `makeBinPath` works just fine with `null`. The new code does not check for it.
