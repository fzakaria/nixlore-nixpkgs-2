From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts: 2020-01-23 -> unstable-2022-04-25 and other changes
Date: Wed, 22 Jun 2022 03:59:27 +0000
Message-ID: <170355.rc903259694@nixpkgs.nixlore.dev>
In-Reply-To: <170355.rc873165626@nixpkgs.nixlore.dev>
References: <170355@nixpkgs.nixlore.dev> <170355.rc873165626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355#discussion_r903259694
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -11,32 +11,48 @@
> [...]
> -        local out_ttf=$out/share/fonts/truetype/noto
> -        install -m444 -Dt $out_ttf phaseIII_only/unhinted/ttf/*/*-${weights}.ttf
> -        install -m444 -Dt $out_ttf phaseIII_only/hinted/ttf/*/*-${weights}.ttf
> -        install -m444 -Dt $out_ttf unhinted/*/*-${weights}.ttf
> -        install -m444 -Dt $out_ttf hinted/*/*-${weights}.ttf
> +        fc-scan ./unhinted -f '"%{fullname[0]}","%{file}"\n' > scan.csv
> +        python $analyzeScan
> +        local out_ttf=$out/share/fonts/google-noto

> This seems like it would break at least `koreader`.

TL;DR: this problem disappears when we [we build koreader from source](https://github.com/NixOS/nixpkgs/pull/178557) instead of trying to rebundle the Debian binaries.

It turns out that nixpkgs' `koreader/default.nix` having a dependency upon nixpkgs' `noto-fonts` is 100% an artifact of the fact that `koreader/default.nix` is not much more than `dpkg -x`.  The problem disappears as soon as we build koreader from source.

Koreader has a [git submodule](https://github.com/koreader/koreader/tree/master/resources) containing the exact font files they expect (since they hardwire so many things, like the fonts' filenames).

These fonts are, for some reason, *not* included in the `.deb` archives that our current `koreader/default.nix` is using.  I suppose this could be in anticipation of Debian policy, although koreader has never been carried by Debian and would need a lot of other more drastic changes in order for them to accept it.  So I really don't know why the fonts get dropped when the `deb` is built.

In any event: my built-from-source `koreader` solves the problem here.
