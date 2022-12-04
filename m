From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jna: init at 4.5.2
Date: Sun, 04 Dec 2022 15:39:16 +0000
Message-ID: <204315.rc1038990311@nixpkgs.nixlore.dev>
In-Reply-To: <204315.rc1038985125@nixpkgs.nixlore.dev>
References: <204315@nixpkgs.nixlore.dev> <204315.rc1038985125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204315#discussion_r1038990311
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/freenet/default.nix b/pkgs/applications/networking/p2p/freenet/default.nix
> @@ -38,8 +30,8 @@ let
>        mkdir -p $out/share/freenet
>        ln -s ${bcprov} $out/share/freenet/bcprov.jar
>        ln -s ${freenet_ext} $out/share/freenet/freenet-ext.jar
> -      ln -s ${jna_platform} $out/share/freenet/jna_platform.jar
> -      ln -s ${jna} $out/share/freenet/jna.jar
> +      ln -s ${jna}/share/java/jna-platform.jar $out/share/freenet/jna_platform.jar

This is linking in the `jna` so that the wrapper script down below can access it. There it will construct the java classpath out of this. I plan on removing this wrapper script eventually, but with this PR I am just swapping out where the `jna.jar` comes from.
