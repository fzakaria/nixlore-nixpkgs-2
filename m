From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-cli: 0.1.7 -> 0.1.8
Date: Tue, 14 Jun 2022 16:21:44 +0000
Message-ID: <177661.rc897033935@nixpkgs.nixlore.dev>
In-Reply-To: <177661.patch.6b0f4f603c16@nixpkgs.nixlore.dev>
References: <177661@nixpkgs.nixlore.dev> <177661.patch.6b0f4f603c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177661#discussion_r897033935
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -28,7 +29,9 @@ stdenv.mkDerivation {
>  
>    installPhase = ''
>      runHook preInstall
> -    install -Dm755 scala-cli $out/bin/scala-cli
> +    install -Dm755 scala-cli $out/bin/.scala-cli-wrapped
> +    makeWrapper $out/bin/.scala-cli-wrapped $out/bin/scala-cli \
> +      --set JAVA_HOME ${jre.home}

scala-cli requires Java 17 or above, and it resolves the version based on JAVA_HOME - in order for it to see the right version I'm adding this wrapper.
