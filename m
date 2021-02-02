From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Agda don't install Everything module
Date: Tue, 02 Feb 2021 17:48:23 +0000
Message-ID: <110512.rc568806436@nixpkgs.nixlore.dev>
In-Reply-To: <110512.rc562818646@nixpkgs.nixlore.dev>
References: <110512@nixpkgs.nixlore.dev> <110512.rc562818646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512#discussion_r568806436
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
> +  runHook postInstall

I fixed the indentation.
