From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: init at 150_28
Date: Mon, 10 Oct 2022 08:37:40 +0000
Message-ID: <194656.rc991035848@nixpkgs.nixlore.dev>
In-Reply-To: <194656.patch.fd41bc31b8cf@nixpkgs.nixlore.dev>
References: <194656@nixpkgs.nixlore.dev> <194656.patch.fd41bc31b8cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194656#discussion_r991035848
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir $out
> +    mv usr/* $out
> +
> +    wrapProgram $out/bin/parsecd \
> +      --prefix LD_LIBRARY_PATH : "$runtimeDependenciesPath" \
> +      --run "$prepareParsec"

```suggestion
    runHook preInstall

    mkdir $out
    mv usr/* $out

    wrapProgram $out/bin/parsecd \
      --prefix LD_LIBRARY_PATH : "$runtimeDependenciesPath" \
      --run "$prepareParsec"

    runHook postInstall
```
