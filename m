From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Sun, 16 Jul 2023 10:39:38 +0000
Message-ID: <225503.rc1264658430@nixpkgs.nixlore.dev>
In-Reply-To: <225503.rc1264561396@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.rc1264561396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1264658430
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -126,7 +127,7 @@ in (buildEnv {
>        rm "$link"
>        makeWrapper "$target" "$link" \
>          --inherit-argv0 \
> -        --prefix PATH : "${lib.makeBinPath [ coreutils gawk ]}:$out/bin" \
> +        --prefix PATH : "${lib.makeBinPath (lib.optional needsGhostscript ghostscript)}:$out/bin" \

Spotted a bug: the `:` between ghostscript and `$out/bin` must be part of the `lib.optional`, otherwise you can get an empty entry in `PATH`. Fixed in new update.
