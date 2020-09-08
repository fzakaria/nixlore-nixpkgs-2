From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebot: init at 4.9.1
Date: Tue, 08 Sep 2020 13:55:49 +0000
Message-ID: <97298.rc484940215@nixpkgs.nixlore.dev>
In-Reply-To: <97298.patch.b1423ee641f1@nixpkgs.nixlore.dev>
References: <97298@nixpkgs.nixlore.dev> <97298.patch.b1423ee641f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97298#discussion_r484940215
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/filebot/default.nix b/pkgs/applications/video/filebot/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/opt
> +    # Since FileBot has depenencies on relative paths between files, all required files are copied to the same location as is.
> +    cp -r filebot.sh lib/ jar/ $out/opt/
> +    mkdir -p $out/bin
> +    # Filebot writes to $APP_DATA, which fails due to read-only filesystem. Using current user .local directory instead.
> +    substituteInPlace $out/opt/filebot.sh \
> +      --replace 'APP_DATA="$FILEBOT_HOME/data/$USER"' 'APP_DATA=''${XDG_DATA_HOME:-$HOME/.local/share}/filebot/data' \

Would just using $XDG_DATA_HOME work? I'm honestly not sure what the section ``${XDG_DATA_HOME:-$HOME...}`` is supposed to do
