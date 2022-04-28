From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: mark major version 12 through 16 as EOL
Date: Thu, 28 Apr 2022 23:09:04 +0000
Message-ID: <170827.c1112734745@nixpkgs.nixlore.dev>
In-Reply-To: <170827@nixpkgs.nixlore.dev>
References: <170827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170827#issuecomment-1112734745
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: value is a set while a string was expected

       at /home/hexa/.cache/nixpkgs-review/pr-170827-1/nixpkgs/lib/versions.nix:20:31:

           19|   */
           20|   major = v: builtins.elemAt (splitVersion v) 0;
             |                               ^
           21|

       … while evaluating 'major'

       at /home/hexa/.cache/nixpkgs-review/pr-170827-1/nixpkgs/lib/versions.nix:20:11:

           19|   */
           20|   major = v: builtins.elemAt (splitVersion v) 0;
             |           ^
           21|

       … from call site

       at /home/hexa/.cache/nixpkgs-review/pr-170827-1/nixpkgs/pkgs/development/compilers/openjdk/meta.nix:8:52:

            7|   mainProgram = "java";
            8|   knownVulnerabilities = optionals (builtins.elem (versions.major version) [ "12" "13" "14" "15" "16" ]) [
             |                                                    ^
            9|     "This OpenJDK version has reached its end of life."

       … while evaluating 'optionals'

       at /home/hexa/.cache/nixpkgs-review/pr-170827-1/nixpkgs/lib/lists.nix:271:5:

          270|     # List to return if condition is true
          271|     elems: if cond then elems else [];
             |     ^
          272|

       … from call site

       at /home/hexa/.cache/nixpkgs-review/pr-170827-1/nixpkgs/pkgs/development/compilers/openjdk/meta.nix:8:26:

            7|   mainProgram = "java";
            8|   knownVulnerabilities = optionals (builtins.elem (versions.major version) [ "12" "13" "14" "15" "16" ]) [
             |                          ^
            9|     "This OpenJDK version has reached its end of life."

       … while evaluating the attribute 'meta.knownVulnerabilities'

       at /home/hexa/.cache/nixpkgs-review/pr-170827-1/nixpkgs/pkgs/development/compilers/openjdk/meta.nix:8:3:

            7|   mainProgram = "java";
            8|   knownVulnerabilities = optionals (builtins.elem (versions.major version) [ "12" "13" "14" "15" "16" ]) [
             |   ^
            9|     "This OpenJDK version has reached its end of life."

       … while evaluating 'isMarkedInsecure'

       at /home/hexa/.cache/nixpkgs-review/pr-170827-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:55:22:

           54|
           55|   isMarkedInsecure = attrs: (attrs.meta.knownVulnerabilities or []) != [];
             |                      ^
           56|

       … from call site

       at /home/hexa/.cache/nixpkgs-review/pr-170827-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:78:7:

           77|   hasAllowedInsecure = attrs:
           78|     !(isMarkedInsecure attrs) ||
             |       ^
           79|     allowInsecurePredicate attrs ||

       … while evaluating 'hasAllowedInsecure'

       at /home/hexa/.cache/nixpkgs-review/pr-170827-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:77:24:

           76|
           77|   hasAllowedInsecure = attrs:
             |                        ^
           78|     !(isMarkedInsecure attrs) ||

       … from call site

       at /home/hexa/.cache/nixpkgs-review/pr-170827-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:287:15:

          286|       { valid = false; reason = "unsupported"; errormsg = "is not supported on ‘${hostPlatform.system}’"; }
          287|     else if !(hasAllowedInsecure attrs) then
             |               ^
          288|       { valid = false; reason = "insecure"; errormsg = "is marked as insecure"; }

       … while evaluating 'checkValidity'

       at /home/hexa/.cache/nixpkgs-review/pr-170827-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:272:19:

          271|   # Along with a boolean flag for each reason
          272|   checkValidity = attrs:
             |                   ^
          273|     {

       … from call site

       at /home/hexa/.cache/nixpkgs-review/pr-170827-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:296:18:

          295|   assertValidity = { meta, attrs }: let
          296|       validity = checkValidity attrs;
             |                  ^
          297|     in validity // {

       … while evaluating 'assertValidity'

       at /home/hexa/.cache/nixpkgs-review/pr-170827-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:295:20:

          294|
          295|   assertValidity = { meta, attrs }: let
             |                    ^
          296|       validity = checkValidity attrs;

       … from call site

       at /home/hexa/.cache/nixpkgs-review/pr-170827-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:338:14:

          337|
          338|   validity = checkMeta { inherit meta attrs; };
             |              ^
          339|

       … while evaluating the attribute 'installPhase' of the derivation 'scala-2.13.8'

       at /home/hexa/.cache/nixpkgs-review/pr-170827-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let
