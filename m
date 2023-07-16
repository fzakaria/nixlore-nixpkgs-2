From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Sun, 16 Jul 2023 10:05:34 +0000
Message-ID: <225503.rc1264653300@nixpkgs.nixlore.dev>
In-Reply-To: <225503.rc1264561396@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.rc1264561396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1264653300
X-GitHub-Login: veprbl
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

Apparently there used to be an issue: https://github.com/NixOS/nixpkgs/commit/01e4d1a67f6062a6c59046dbc4461659ccff8031
Unfortunately we didn't get a regression test contributed at that time.
