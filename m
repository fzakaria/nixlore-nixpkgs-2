From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Agda don't install Everything module
Date: Fri, 22 Jan 2021 18:00:38 +0000
Message-ID: <110512.rc562807904@nixpkgs.nixlore.dev>
In-Reply-To: <110512.patch.226299e1a2e8@nixpkgs.nixlore.dev>
References: <110512@nixpkgs.nixlore.dev> <110512.patch.226299e1a2e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512#discussion_r562807904
X-GitHub-Login: alexarice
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

Is this necessary? If the `Everything.agda` file is actually called `Everything.agda.tex` then the `everythingFile` variable should be `Everything.agda.tex` right?
