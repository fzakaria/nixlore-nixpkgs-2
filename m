From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-java-format: fix for jdk 16
Date: Thu, 30 Sep 2021 18:09:50 +0000
Message-ID: <139997.rc719645597@nixpkgs.nixlore.dev>
In-Reply-To: <139997.rc719635731@nixpkgs.nixlore.dev>
References: <139997@nixpkgs.nixlore.dev> <139997.rc719635731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139997#discussion_r719645597
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/google-java-format/default.nix b/pkgs/development/tools/google-java-format/default.nix
> @@ -17,11 +17,17 @@ stdenv.mkDerivation rec {
> [...]
>      runHook preInstall
>  
> -    mkdir -p $out/{bin,share/google-java-format}
> -    install -D ${src} $out/share/google-java-format/google-java-format.jar
> -
> -    makeWrapper ${jre}/bin/java $out/bin/google-java-format \
> -      --add-flags "-jar $out/share/google-java-format/google-java-format.jar"
> +    mkdir -p $out/{bin,${pname}/share}

I just made that revision too quickly, thanks for catching it. Hopefully it's good to go now.
