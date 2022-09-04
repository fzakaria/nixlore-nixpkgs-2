From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: use FHS env
Date: Sun, 04 Sep 2022 11:19:19 +0000
Message-ID: <189546.rc962295936@nixpkgs.nixlore.dev>
In-Reply-To: <189546.patch.867c189ae21f@nixpkgs.nixlore.dev>
References: <189546@nixpkgs.nixlore.dev> <189546.patch.867c189ae21f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189546#discussion_r962295936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/filebot/default.nix b/pkgs/applications/video/filebot/default.nix
> @@ -1,52 +1,60 @@
> [...]
> +      substituteInPlace $out/opt/filebot.sh \
> +        --replace 'APP_DATA="$FILEBOT_HOME/data/$(id -u)"' 'APP_DATA=''${XDG_DATA_HOME:-$HOME/.local/share}/filebot/data' \
> +        --replace '$FILEBOT_HOME/data/.license' '$APP_DATA/.license'
> +      wrapProgram $out/opt/filebot.sh \
> +        --prefix PATH : ${lib.makeBinPath [ openjdk17 ]}
> +      # Expose the binary in bin to make runnable.
> +      ln -s $out/opt/filebot.sh $out/bin/filebot
>      '';

```suggestion
    installPhase = ''
      runHook preInstall

      mkdir -p $out/opt $out/bin
      # Since FileBot has dependencies on relative paths between files, all required files are copied to the same location as is.
      cp -r filebot.sh lib/ jar/ $out/opt/
      # Filebot writes to $APP_DATA, which fails due to read-only filesystem. Using current user .local directory instead.
      substituteInPlace $out/opt/filebot.sh \
        --replace 'APP_DATA="$FILEBOT_HOME/data/$(id -u)"' 'APP_DATA=''${XDG_DATA_HOME:-$HOME/.local/share}/filebot/data' \
        --replace '$FILEBOT_HOME/data/.license' '$APP_DATA/.license'
      wrapProgram $out/opt/filebot.sh \
        --prefix PATH : ${lib.makeBinPath [ openjdk17 ]}
      # Expose the binary in bin to make runnable.
      ln -s $out/opt/filebot.sh $out/bin/filebot

      runHook postInstall
    '';
```
