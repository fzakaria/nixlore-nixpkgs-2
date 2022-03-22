From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Tue, 22 Mar 2022 17:51:30 +0000
Message-ID: <164879.c1075444361@nixpkgs.nixlore.dev>
In-Reply-To: <164879@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#issuecomment-1075444361
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin, `nixpkgs-review` breaks with the following error:

```
error: attribute 'x86_64-darwin' missing

       at /Users/wcohen/.cache/nixpkgs-review/pr-164879-1/nixpkgs/pkgs/tools/audio/essentia-extractor/default.nix:15:10:

           14|
           15|   arch = arch_table.${stdenv.system};
             |          ^
           16|   sha = sha_table.${stdenv.system};

       … while evaluating the attribute 'name'

       at /Users/wcohen/.cache/nixpkgs-review/pr-164879-1/nixpkgs/pkgs/build-support/fetchurl/default.nix:125:3:

          124| stdenvNoCC.mkDerivation {
          125|   name =
             |   ^
          126|     if showURLs then "urls"

       … while evaluating the derivation attribute 'name'

       at /Users/wcohen/.cache/nixpkgs-review/pr-164879-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'src' of the derivation 'essentia-extractor-2.1_beta2'

       at /Users/wcohen/.cache/nixpkgs-review/pr-164879-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'postPatch' of the derivation 'acousticbrainz-client-0.1'

       at /Users/wcohen/.cache/nixpkgs-review/pr-164879-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'out.outPath'

       at /Users/wcohen/.cache/nixpkgs-review/pr-164879-1/nixpkgs/lib/customisation.nix:157:13:

          156|             drvPath = assert condition; drv.${outputName}.drvPath;
          157|             outPath = assert condition; drv.${outputName}.outPath;
             |             ^
          158|           };

       … while querying the derivation named 'acousticbrainz-client-0.1'
https://github.com/NixOS/nixpkgs/pull/164879 failed to build
```

Still trying to work on it with a linux machine instead, but it's pulling extremely slowly from cache so it looks like there's a lot of pre-proj dependencies that will still have to rebuild there for me.
