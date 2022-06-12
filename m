From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sil-q: init at 1.5.0
Date: Sun, 12 Jun 2022 21:32:57 +0000
Message-ID: <177331.rc895236090@nixpkgs.nixlore.dev>
In-Reply-To: <177331.rc895234850@nixpkgs.nixlore.dev>
References: <177331@nixpkgs.nixlore.dev> <177331.rc895234850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177331#discussion_r895236090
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

`--set` was what I tried before, but I couldn't get it to work; it kept escaping `$HOME` in some way or other, and the error that was pointed out above was due to me trying to then switch to `~`. I think that's why `--run "export ..."` is used in Sil's `default.nix` in the first place, but I'll try again tomorrow :)
