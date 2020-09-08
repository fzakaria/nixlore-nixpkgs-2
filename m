From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebot: init at 4.9.1
Date: Tue, 08 Sep 2020 21:50:57 +0000
Message-ID: <97298.rc485216041@nixpkgs.nixlore.dev>
In-Reply-To: <97298.rc484940215@nixpkgs.nixlore.dev>
References: <97298@nixpkgs.nixlore.dev> <97298.rc484940215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97298#discussion_r485216041
X-GitHub-Login: felschr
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

It's a fallback in case `$XDG_DATA_HOME` doesn't exist, which is the case in my setup.
