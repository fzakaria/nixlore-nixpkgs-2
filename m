From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 3.7.1 -> 4.5.0, revise build plan system
Date: Thu, 04 Feb 2021 22:50:23 +0000
Message-ID: <111878.rc570598463@nixpkgs.nixlore.dev>
In-Reply-To: <111878.rc570345132@nixpkgs.nixlore.dev>
References: <111878@nixpkgs.nixlore.dev> <111878.rc570345132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111878#discussion_r570598463
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -50,19 +49,16 @@ stdenv.mkDerivation rec {
> [...]
> +  inherit privateBuildPlan extraParameters;
> +  passAsFile = [ "privateBuildPlan" "extraParameters" ];
>  
>    configurePhase = ''
>      runHook preConfigure
>      ${lib.optionalString (privateBuildPlan != null) ''
> -      remarshal -i "$privateBuildPlanJSONPath" -o private-build-plans.toml -if json -of toml
> +      cat "$privateBuildPlanPath" > private-build-plans.toml

No idea, to be honest. Should be an easy fix!
