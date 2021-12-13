From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minecraft-server: package major versions
Date: Mon, 13 Dec 2021 14:03:51 +0000
Message-ID: <150197.rc767785272@nixpkgs.nixlore.dev>
In-Reply-To: <150197.patch.ed372d6901fc@nixpkgs.nixlore.dev>
References: <150197@nixpkgs.nixlore.dev> <150197.patch.ed372d6901fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150197#discussion_r767785272
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft-server/derivation.nix b/pkgs/games/minecraft-server/derivation.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/lib/minecraft
> +    cp -v $src $out/lib/minecraft/server.jar
> +
> +    cat > $out/bin/minecraft-server << EOF
> +    #!/bin/sh
> +    exec ${jre_headless}/bin/java \$@ -jar $out/lib/minecraft/server.jar nogui

What version is the jre? Newer versions run best with the latest, but anything older than 1.16 (if I remember correctly) needs to run on java 8 to run well. 
I've had some bugs client side before, because I was using version 16 of java with 1.8
