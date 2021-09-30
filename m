From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-java-format: fix for jdk 16
Date: Thu, 30 Sep 2021 17:43:25 +0000
Message-ID: <139997.rc719627277@nixpkgs.nixlore.dev>
In-Reply-To: <139997.rc719598970@nixpkgs.nixlore.dev>
References: <139997@nixpkgs.nixlore.dev> <139997.rc719598970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139997#discussion_r719627277
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/google-java-format/default.nix b/pkgs/development/tools/google-java-format/default.nix
> @@ -17,11 +17,17 @@ stdenv.mkDerivation rec {
> [...]
>  
> -    mkdir -p $out/{bin,share/google-java-format}
> -    install -D ${src} $out/share/google-java-format/google-java-format.jar
> -
> -    makeWrapper ${jre}/bin/java $out/bin/google-java-format \
> -      --add-flags "-jar $out/share/google-java-format/google-java-format.jar"
> +    mkdir -p $out/{bin,share}
> +    install -D ${src} $out/share/google-java-format-${version}-all-deps.jar

Restored it.

Now that I know there are guidelines for this, maybe I'll clean up some of the other java packages, since I've come across so many variations in the repo.
