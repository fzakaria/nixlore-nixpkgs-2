From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Fri, 09 Oct 2020 20:55:06 +0000
Message-ID: <100085.rc502666970@nixpkgs.nixlore.dev>
In-Reply-To: <100085.patch.4600ea9c31f9@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev> <100085.patch.4600ea9c31f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#discussion_r502666970
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/miranda/default.nix b/pkgs/development/compilers/miranda/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  makeFlags = [ "CFLAGS=-O2" ];
> +
> +  buildFlags = [ "cleanup" "all" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`.

Though, in this case, it might be sufficient to rely on the default `installPhase` when setting:

```
makeFlags = [
  "BIN=${placeholder "out"}/bin"
  "LIB=${placeholder "out"}/lib"
  "MAN=${placeholder "out"}/share/man/man1"
];
```
