From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popsicle: init at unstable-2021-12-20
Date: Fri, 31 Dec 2021 13:03:29 +0000
Message-ID: <152856.rc777001350@nixpkgs.nixlore.dev>
In-Reply-To: <152856.patch.d2e6d89ba704@nixpkgs.nixlore.dev>
References: <152856@nixpkgs.nixlore.dev> <152856.patch.d2e6d89ba704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152856#discussion_r777001350
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/popsicle/default.nix b/pkgs/tools/misc/popsicle/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ]);
> +
> +  installPhase = ''
> +    make install PREFIX=$out DESTDIR=$out
> +
> +    mv $out/usr/local/* $out
> +    rm $out/usr  -rf
> +  '';

```suggestion
  makeFlags = [ 
    "PREFIX=${placeholder "out"
    "DESTDIR=${placeholder "out"}"
  ];

  postInstall = ''
    mv $out/usr/local/* $out
    rm $out/usr  -rf
  '';
```
