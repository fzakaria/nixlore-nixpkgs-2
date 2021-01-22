From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Agda don't install Everything module
Date: Fri, 22 Jan 2021 18:33:57 +0000
Message-ID: <110512.rc562829656@nixpkgs.nixlore.dev>
In-Reply-To: <110512.rc562807904@nixpkgs.nixlore.dev>
References: <110512@nixpkgs.nixlore.dev> <110512.rc562807904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512#discussion_r562829656
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -70,8 +72,8 @@ let
>          installPhase = if installPhase != null then installPhase else ''
>            runHook preInstall
>            mkdir -p $out
> -          find \( ${concatMapStringsSep " -or " (p: "-name '*.${p}'") (extensions ++ extraExtensions)} \) -exec cp -p --parents -t "$out" {} +
> -          runHook postInstall
> +          find -not \( -path ${everythingFile} -or -path ${interfaceFile everythingFile} \) -and \( ${concatMapStringsSep " -or " (p: "-name '*.${p}'") (extensions ++ extraExtensions)} \) -exec cp -p --parents -t "$out" {} +

The interface function should return the path to the interface file, e.g.

```
interfaceFile "src/Everything.lagda.tex" == "src/Everything.agdai"
```

The intention is that we don't copy the `everythingFile` nor the compiled interface file.
