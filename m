From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: add x86_64-darwin hostPlatform
Date: Wed, 10 Nov 2021 20:35:10 +0000
Message-ID: <145407.c965725046@nixpkgs.nixlore.dev>
In-Reply-To: <145407@nixpkgs.nixlore.dev>
References: <145407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145407#issuecomment-965725046
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The trace in question:

```
error: infinite recursion encountered

       at /Users/tristan.gosselin-hane/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:228:14:

          227|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          228|       inherit stdenv;
             |              ^
          229|

       … while evaluating the attribute 'stdenv' of the derivation 'MacOS_SDK-x86_64-apple-darwin-10.12'

       at /Users/tristan.gosselin-hane/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'disallowedRequisites' of the derivation 'apple-framework-CoreFoundation-x86_64-apple-darwin'

       at /Users/tristan.gosselin-hane/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'defaultBuildInputs' of the derivation 'stdenv-darwin'

       at /Users/tristan.gosselin-hane/src/nixpkgs/pkgs/stdenv/generic/default.nix:97:14:

           96|     // {
           97|       inherit name;
             |              ^
           98|

       … while evaluating the attribute 'stdenv' of the derivation 'hello-x86_64-apple-darwin-2.10'

       at /Users/tristan.gosselin-hane/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let
```
