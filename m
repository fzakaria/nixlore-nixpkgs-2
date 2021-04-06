From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mftrace: init at 1.2.20
Date: Tue, 06 Apr 2021 14:59:24 +0000
Message-ID: <118660.rc607929435@nixpkgs.nixlore.dev>
In-Reply-To: <118660.rc607898776@nixpkgs.nixlore.dev>
References: <118660@nixpkgs.nixlore.dev> <118660.rc607898776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118660#discussion_r607929435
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

Just for the record, I tried implementing a `passthru.withEnv` function that wraps a minimal build (i.e. without `postInstall`) with whatever you pass it. I took inspiration from some `passthru.withPlugins` I have seen around. It worked very well, but it also felt overkill (I had to create an `mftraceMinimal` as well to keep things properly overrideable).
