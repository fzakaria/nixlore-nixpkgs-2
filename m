From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.texdoc: build Data.tlpdb.lua
Date: Mon, 21 Jun 2021 19:06:14 +0000
Message-ID: <127492.rc655635463@nixpkgs.nixlore.dev>
In-Reply-To: <127492.rc655239424@nixpkgs.nixlore.dev>
References: <127492@nixpkgs.nixlore.dev> <127492.rc655239424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127492#discussion_r655635463
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -56,6 +57,33 @@ let
> [...]
> +          if [[ -f "$out"/scripts/texdoc/texdoc.tlu ]]; then
> +            patch -p1 -d "$out" < "${reproPatch}"
> +
> +            unxz --stdout "${tlpdb}" > texlive.tlpdb
> +
> +            TEXMFCNF="${bin.core}"/share/texmf-dist/web2c TEXMF="$out" TEXMFVAR=. \
> +              "${bin.luatex}"/bin/texlua "$out"/scripts/texdoc/texdoc.tlu \
> +              -c texlive_tlpdb=texlive.tlpdb -lM texdoc || :

I have added a dummy doc file in the build folder, otherwise `texdoc` returns an error (hence the original `|| :`). Now `texdoc` should return 0 unless there is an actual problem.
