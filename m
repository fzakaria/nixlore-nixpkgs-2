From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive.combine: improve creation of language files
Date: Sat, 26 Jun 2021 12:25:01 +0000
Message-ID: <127489.rc659161939@nixpkgs.nixlore.dev>
In-Reply-To: <127489.rc658340513@nixpkgs.nixlore.dev>
References: <127489@nixpkgs.nixlore.dev> <127489.rc658340513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127489#discussion_r659161939
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
> @@ -105,4 +105,16 @@
> [...]
> +  hyphen-base = runCommandNoCC "texlive-test-hyphen-base" {
> +    schemeFull = texlive.combined.scheme-full;
> +    hyphenBase = lib.head texlive.hyphen-base.pkgs;
> +  } ''
> +    mkdir "$out"
> +
> +    for fname in language.{dat,def,dat.lua} ; do
> +      diff -u {"$hyphenBase","$schemeFull"/share/texmf}/tex/generic/config/"$fname" | tee "$out/$fname.patch"

I have updated the tests to check `scheme-infraonly` as well. Now they are more likely to fail if a future update requires changes to `hyphens.sed`.
