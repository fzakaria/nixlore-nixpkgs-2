From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mftrace: init at 1.2.20
Date: Tue, 06 Apr 2021 20:24:11 +0000
Message-ID: <118660.rc608155677@nixpkgs.nixlore.dev>
In-Reply-To: <118660.rc607898776@nixpkgs.nixlore.dev>
References: <118660@nixpkgs.nixlore.dev> <118660.rc607898776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118660#discussion_r608155677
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

@SuperSandro2000 is it ok if I hardcode `potrace` and `fontforge` inside `postInstall`, say after checking that they are not `null`? Then one can write e.g. `fontforge = ghostscript` or `fontforge = null` if they want to override those.

On a related note, I'll try to make make `mftrace` compatible with `texlive.combine`, so if one wants to bind `mftrace` with a particular `texlive` instance they can use that mechanism. It sounds better than what I was trying to do here.
