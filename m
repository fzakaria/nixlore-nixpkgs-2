From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minecraft-server: package major versions
Date: Wed, 15 Dec 2021 03:44:41 +0000
Message-ID: <150197.rc769219395@nixpkgs.nixlore.dev>
In-Reply-To: <150197.rc767785272@nixpkgs.nixlore.dev>
References: <150197@nixpkgs.nixlore.dev> <150197.rc767785272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150197#discussion_r769219395
X-GitHub-Login: jyooru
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

Yep, the API does provide some info on this:
```json
  "id": "1.16.5",
  "javaVersion": {
    "component": "jre-legacy",
    "majorVersion": 8
  }
```
I'll fix this now.
