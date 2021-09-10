From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chowtapemodel: unstable-2020-12-12 -> 2.10.0
Date: Fri, 10 Sep 2021 19:09:31 +0000
Message-ID: <136762.rc706410624@nixpkgs.nixlore.dev>
In-Reply-To: <136762.patch.4a81937388d5@nixpkgs.nixlore.dev>
References: <136762@nixpkgs.nixlore.dev> <136762.patch.4a81937388d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136762#discussion_r706410624
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/CHOWTapeModel/default.nix b/pkgs/applications/audio/CHOWTapeModel/default.nix
> @@ -1,62 +1,106 @@
> [...]
> +    gcc-unwrapped
>    ];
>  
> -  buildPhase = ''
> -    cd Plugin/
> -    ./build_linux.sh
> -  '';
> +  cmakeFlags = [ "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"

```suggestion
  cmakeFlags = [ "-DCMAKE_AR=${stdenv.cc.targetPrefix}ar"
```
same for the two other below
