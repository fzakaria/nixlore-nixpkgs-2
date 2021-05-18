From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Tue, 18 May 2021 12:11:50 +0000
Message-ID: <123426.rc634316759@nixpkgs.nixlore.dev>
In-Reply-To: <123426.rc634264576@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev> <123426.rc634264576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#discussion_r634316759
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/brscan5/default.nix b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    ETCDIR=$out/etc/opt/brother/scanner/brscan5
> +    mkdir -p $ETCDIR
> +    cp -rp $PATH_TO_BRSCAN5/{models,brscan5.ini,brsanenetdevice.cfg} $ETCDIR/
> +
> +    runHook postInstall
> +  '';
> +
> +  dontStrip = true;

The 'brscan4' package which this is based on is not using stripping. I'll try it out with stripping.
