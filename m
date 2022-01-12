From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2021.20210408 -> 2021.20211227
Date: Wed, 12 Jan 2022 04:45:17 +0000
Message-ID: <154105.rc782704909@nixpkgs.nixlore.dev>
In-Reply-To: <154105.rc782480756@nixpkgs.nixlore.dev>
References: <154105@nixpkgs.nixlore.dev> <154105.rc782480756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154105#discussion_r782704909
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -373,7 +375,7 @@ texlinks = stdenv.mkDerivation rec {
>      # Patch texlinks.sh back to 2015 version;
>      # otherwise some bin/ links break, e.g. xe(la)tex.
>      patch --verbose -R scripts/texlive-extra/texlinks.sh < '${./texlinks.diff}'
> -    install -Dm555 scripts/texlive-extra/texlinks.sh "$out"
> +    install -Dm555 scripts/texlive-extra/texlinks.sh "$out"/bin/texlinks.sh

The name could be anything here, but, yes, things going from texmf/scripts to bin lose the filename extension.
