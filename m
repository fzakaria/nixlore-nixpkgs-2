From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SoliCurses: init at unstable-2022-02-13
Date: Thu, 13 Oct 2022 06:19:54 +0000
Message-ID: <195694.rc994201638@nixpkgs.nixlore.dev>
In-Reply-To: <195694.rc994076764@nixpkgs.nixlore.dev>
References: <195694@nixpkgs.nixlore.dev> <195694.rc994076764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195694#discussion_r994201638
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/solicurses/default.nix b/pkgs/games/solicurses/default.nix
> @@ -0,0 +1,38 @@
> [...]
> + preBuild = ''
> +   cd build
> + '';
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    ls -R
> +    install SoliCurses.out $out/bin/solicurses
> +  '';

admited, the `ls -R` was for debugging and isn't necessary, but without the `mkdir` the `install` fails with "no such file or directory"
