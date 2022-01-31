From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redux: init at 1.2.2
Date: Mon, 31 Jan 2022 20:07:41 +0000
Message-ID: <156733.rc796024256@nixpkgs.nixlore.dev>
In-Reply-To: <156733.patch.d4e5a11c50b1@nixpkgs.nixlore.dev>
References: <156733@nixpkgs.nixlore.dev> <156733.patch.d4e5a11c50b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156733#discussion_r796024256
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/redux/default.nix b/pkgs/applications/audio/redux/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  buildInputs = [ libX11 alsa-lib stdenv.cc.cc.lib ];
> +
> +  installPhase = ''
> +    OUTDIR=$out/lib/vst2/RenoiseRedux.vst2
> +    mkdir -p $OUTDIR
> +    cp -r ./renoise_redux_x86_64/* $OUTDIR

```suggestion
    cp -r ./renoise_redux_x86_64/* $OUTDIR
    
    runHook postInstall
```
