From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rscw: init at 0.1e
Date: Sat, 21 May 2022 13:35:08 +0000
Message-ID: <173883.rc878696352@nixpkgs.nixlore.dev>
In-Reply-To: <173883.patch.949f4a227b50@nixpkgs.nixlore.dev>
References: <173883@nixpkgs.nixlore.dev> <173883.patch.949f4a227b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173883#discussion_r878696352
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/rscw/default.nix b/pkgs/applications/radio/rscw/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  setSourceRoot = "sourceRoot=`pwd`";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ gtk2 fftw ];
> +
> +  installPhase = ''
> +    mkdir -pv $out/bin
> +    install -m 0755 noisycw $out/bin/noisycw

```suggestion
    install -Dm 0755 noisycw $out/bin/noisycw
```
-D creates the directory for us
