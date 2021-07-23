From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apksigner: for apksigcopier, diffoscope, fdroidserver
Date: Fri, 23 Jul 2021 18:52:09 +0000
Message-ID: <131258.rc675790232@nixpkgs.nixlore.dev>
In-Reply-To: <131258.patch.407c9d443775@nixpkgs.nixlore.dev>
References: <131258@nixpkgs.nixlore.dev> <131258.patch.407c9d443775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131258#discussion_r675790232
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1105,6 +1105,16 @@ in
> [...]
> +    let
> +      jdk = jdk11;
> +      build-tools = androidenv.androidPkgs_9_0.build-tools;
> +    in runCommand "apksigner" { nativeBuildInputs = [ makeWrapper ]; } ''
> +      mkdir -p $out/bin
> +      makeWrapper "${jdk}/bin/java" "$out/bin/apksigner" \
> +        --add-flags "-jar ${builtins.head build-tools}/libexec/android-sdk/build-tools/30.0.3/lib/apksigner.jar"
> +    '';

Please put this in its own file and make the commit message start with `apksigner: init`.
