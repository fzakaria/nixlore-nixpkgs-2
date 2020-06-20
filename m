From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.spacy: fix build
Date: Sat, 20 Jun 2020 15:50:07 +0000
Message-ID: <91152.rc443140444@nixpkgs.nixlore.dev>
In-Reply-To: <91152.rc443139749@nixpkgs.nixlore.dev>
References: <91152@nixpkgs.nixlore.dev> <91152.rc443139749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91152#discussion_r443140444
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -54,9 +54,15 @@ buildPythonPackage rec {
> [...]
> 
>    postPatch = ''
> -    substituteInPlace setup.cfg --replace "thinc==7.4.1" "thinc>=7.4.1,<8"
> +    substituteInPlace setup.cfg \
> +      --replace "catalogue>=0.0.7,<1.1.0" "catalogue>=0.0.7,<2.1.0" \
> +      --replace "plac>=0.9.6,<1.2.0" "plac>=0.9.6,<1.3.0" \
> +      --replace "srsly>=1.0.2,<1.1.0" "srsly>=1.0.2,<2.1.0" \
> +      --replace "thinc==7.4.1" "thinc>=7.4.1,<8"

I am worried that this will at some point introduce incompatible versions. For most of the spaCy ecosystem packages, we have disabled tests because they don't work with sandboxing, so builds may not show incompatibilities. Also, the spaCy people always pick fairly specific versions, even if they have newer versions of packages out, which seems to suggest that they anticipate incompatibilities (and do not follow semver).

At some point I had a NixOS test for spaCy that loaded the small English model and verified the output of some sentences to known-good output. I guess adding such a test could be a good way to have looser bounds while still having some guarantees that it actually works.

Do you think this is a good way to proceed? If so, I'll update this PR with the more relaxed bounds and do a separate PR with a NixOS test.
