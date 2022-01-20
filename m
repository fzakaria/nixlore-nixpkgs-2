From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purpur: init at 1.17.1r1428
Date: Thu, 20 Jan 2022 18:51:46 +0000
Message-ID: <150225.rc789061058@nixpkgs.nixlore.dev>
In-Reply-To: <150225.patch.e54ce2616e86@nixpkgs.nixlore.dev>
References: <150225@nixpkgs.nixlore.dev> <150225.patch.e54ce2616e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150225#discussion_r789061058
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/purpur/default.nix b/pkgs/games/purpur/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cp -v $src $out/lib/minecraft/server.jar
> +
> +    cat > $out/bin/minecraft-server << EOF
> +    #!/bin/sh
> +    exec ${jre_headless}/bin/java \$@ -jar $out/lib/minecraft/server.jar nogui
> +    EOF
> +
> +    chmod +x $out/bin/minecraft-server

This requires `makeWrapper` in `nativeBuildInputs`, but it looks a bit cleaner:
```suggestion
    makeWrapper ${jre_headless}/bin/java $out/bin/minecraft-server \
      --add-flags "-jar $out/lib/minecraft/server.jar nogui"
```
