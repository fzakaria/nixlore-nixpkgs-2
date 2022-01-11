From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2021.20210408 -> 2021.20211227
Date: Tue, 11 Jan 2022 19:54:58 +0000
Message-ID: <154105.rc782480756@nixpkgs.nixlore.dev>
In-Reply-To: <154105.patch.9fcb1258a85c@nixpkgs.nixlore.dev>
References: <154105@nixpkgs.nixlore.dev> <154105.patch.9fcb1258a85c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154105#discussion_r782480756
X-GitHub-Login: xworld21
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

Very good idea. I believe its manpage is `texlinks` so we might as well remove the extension?
```suggestion
    install -Dm555 scripts/texlive-extra/texlinks.sh "$out"/bin/texlinks
```
