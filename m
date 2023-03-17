From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-nine-standalone: init at 0.9
Date: Fri, 17 Mar 2023 23:05:25 +0000
Message-ID: <220853.rc1140799940@nixpkgs.nixlore.dev>
In-Reply-To: <220853.r1346818657@nixpkgs.nixlore.dev>
References: <220853@nixpkgs.nixlore.dev> <220853.r1346818657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220853#discussion_r1140799940
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/wine-nine-standalone/default.nix b/pkgs/misc/wine-nine-standalone/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  # Until and unless upstream issue https://github.com/iXit/wine-nine-standalone/issues/150
> +  # is resolved, this setup script is preferable.
> +  # When that gets fixed, WINEDLLPATH could be used instead.
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    substitute ${./setup_nine.sh} $out/bin/setup_nine.sh \

`${lib.escapeShellArg ./setup_nine.sh}`
