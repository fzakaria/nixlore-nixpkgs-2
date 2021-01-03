From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: build Arc from source
Date: Sun, 03 Jan 2021 16:32:40 +0000
Message-ID: <108274.rc551026859@nixpkgs.nixlore.dev>
In-Reply-To: <108274.patch.9dffffeb2e55@nixpkgs.nixlore.dev>
References: <108274@nixpkgs.nixlore.dev> <108274.patch.9dffffeb2e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108274#discussion_r551026859
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -93,20 +106,84 @@ let
> [...]
>      mkdir -p $out/bin
>      makeWrapper ${jre}/bin/java $out/bin/mindustry-server \
>        --add-flags "-jar $out/share/mindustry-server.jar"
>    '';
>  
> +  glew-egl = glew.overrideAttrs (oldAttrs: {
> +    pname = "glew-egl";
> +    makeFlags = [ "SYSTEM=linux-egl" ];

Maybe this line should be:
```nix
makeFlags = oldAttrs.makeFlags ++ [ "SYSTEM=linux-egl" ];
```
This way, we pick up other `makeFlags` from the underlying derivation in the future. I know that there is already a `"SYSTEM=...` line in there, but as far as I know `make` will override those flags, so it could work. But please check for yourself, if this change makes sense.
