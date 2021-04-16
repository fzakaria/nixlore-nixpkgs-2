From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluejeans: 2.19.0 -> 2.21.3
Date: Fri, 16 Apr 2021 10:52:02 +0000
Message-ID: <119599.rc614747161@nixpkgs.nixlore.dev>
In-Reply-To: <119599.patch.c6eb90a967c9@nixpkgs.nixlore.dev>
References: <119599@nixpkgs.nixlore.dev> <119599.patch.c6eb90a967c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119599#discussion_r614747161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/bluejeans/default.nix b/pkgs/applications/networking/instant-messengers/bluejeans/default.nix
> @@ -108,7 +110,8 @@ stdenv.mkDerivation rec {
>  
>      makeWrapper $out/opt/BlueJeans/bluejeans-v2 $out/bin/bluejeans \
>        --set LD_LIBRARY_PATH "${libPath}":"${placeholder "out"}"/opt/BlueJeans \
> -      --set LD_PRELOAD "$out"/opt/BlueJeans/liblocaltime64_stub.so
> +      --set LD_PRELOAD "$out"/opt/BlueJeans/liblocaltime64_stub.so \
> +      --prefix PATH : ${xdg-utils}/bin

```suggestion
      --prefix PATH : ${lib.makeBinPath [ xdg-utils ]}
```
