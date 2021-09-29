From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-native: init at 1.5.31
Date: Wed, 29 Sep 2021 21:43:10 +0000
Message-ID: <138343.rc718906620@nixpkgs.nixlore.dev>
In-Reply-To: <138343.patch.40ec6c3010ee@nixpkgs.nixlore.dev>
References: <138343@nixpkgs.nixlore.dev> <138343.patch.40ec6c3010ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138343#discussion_r718906620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
> @@ -1,43 +1,100 @@
> [...]
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      rm "bin/"*.bat
> +      mv * $out
> +
> +      for p in $(ls $out/bin/) ; do
> +        wrapProgram $out/bin/$p --prefix PATH ":" ${jre}/bin ;

```suggestion
        wrapProgram $out/bin/$p --prefix PATH ":" ${lib.makeBinPath [ jre ]}
```
