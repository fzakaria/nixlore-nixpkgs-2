From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nawk: 20180827 -> unstable-2021-02-15, fix noweb and nawk cross-complation
Date: Tue, 09 Mar 2021 23:37:38 +0000
Message-ID: <114657.rc590827911@nixpkgs.nixlore.dev>
In-Reply-To: <114657.patch.d3c32a980b14@nixpkgs.nixlore.dev>
References: <114657@nixpkgs.nixlore.dev> <114657.patch.d3c32a980b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114657#discussion_r590827911
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/noweb/default.nix b/pkgs/development/tools/literate-programming/noweb/default.nix
> @@ -54,7 +57,7 @@ let noweb = stdenv.mkDerivation rec {
>          # NOTE: substituteInPlace breaks Icon binaries, so make sure the script
>          #       uses (n)awk before calling.
>          if grep -q nawk "$f"; then
> -            substituteInPlace "$f" --replace "nawk" "${gawk}/bin/awk"
> +            substituteInPlace "$f" --replace "nawk" "${nawk}/bin/awk"

Will you please add `$out/lib/noweb/pipedocs` to the list of files to patch? Maybe something like this:
```diff
-             $out/lib/noweb/{noidx,unmarkup}; do
+             $out/lib/noweb/{noidx,pipedocs,unmarkup}; do
```
