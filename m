From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sil-q: init at 1.5.0
Date: Mon, 13 Jun 2022 08:53:12 +0000
Message-ID: <177331.rc895481449@nixpkgs.nixlore.dev>
In-Reply-To: <177331.rc895234850@nixpkgs.nixlore.dev>
References: <177331@nixpkgs.nixlore.dev> <177331.rc895234850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177331#discussion_r895481449
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sil-q/default.nix b/pkgs/games/sil-q/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  makefile = "Makefile.std";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp sil $out/bin
> +    wrapProgram $out/bin/sil \
> +      --run "set -u" \
> +      --run "export ANGBAND_PATH=\$HOME/.sil" \

I've kept `--run`: It seems impossible to use `--set` and still point to the user's `$HOME` correctly, as the resulting shell code has quotes around the variable value with `--set`. Otherwise the shell output is identical.
