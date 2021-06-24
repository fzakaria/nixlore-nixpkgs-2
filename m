From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive.combine: improve creation of language files
Date: Thu, 24 Jun 2021 22:56:26 +0000
Message-ID: <127489.rc658340513@nixpkgs.nixlore.dev>
In-Reply-To: <127489.patch.d26a4266e276@nixpkgs.nixlore.dev>
References: <127489@nixpkgs.nixlore.dev> <127489.patch.d26a4266e276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127489#discussion_r658340513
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

This may not be obvious from the PR: the generated language files will now be identical to the originals in `scheme-full` (i.e. I got rid of the duplicated `% from` lines created by the old `hyphens.sed`). So I have added a test, after seeing how @veprbl added a test for `texdoc`. A test seems like a good idea, a breaking change in the language files might go undetected otherwise.
