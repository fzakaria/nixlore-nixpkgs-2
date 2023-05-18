From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: 23.03 -> 23.05
Date: Thu, 18 May 2023 15:17:29 +0000
Message-ID: <232621.c1553219454@nixpkgs.nixlore.dev>
In-Reply-To: <232621@nixpkgs.nixlore.dev>
References: <232621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232621#issuecomment-1553219454
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed:

Logs
```console
error: path '/nix/store/bg4a2x0lr8wnqagf9cvs67i2vq8hyf3h-source.drv' is not valid

       … while realising the context of path '/nix/store/cphj7swlr4szwd1xqpiijn42i65w49iy-source/languages.toml'

       at /home/felschr/.cache/nixpkgs-review/pr-232621-1/nixpkgs/pkgs/applications/editors/helix/grammars.nix:10:40:

            9|   # similiar to https://github.com/helix-editor/helix/blob/23.05/grammars.nix
           10|   languagesConfig = builtins.fromTOML (builtins.readFile "${helix.src}/languages.toml");
             |                                        ^
           11|   isGitGrammar = grammar:

       … while evaluating the attribute 'buildCommand' of the derivation 'helix-tree-sitter-grammars'

       at /home/felschr/.cache/nixpkgs-review/pr-232621-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:303:7:

          302|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          303|       name =
             |       ^
          304|         let

       … while evaluating the attribute 'postInstall' of the derivation 'helix-23.05'

       at /home/felschr/.cache/nixpkgs-review/pr-232621-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:303:7:

          302|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          303|       name =
             |       ^
          304|         let

       … while querying the derivation named 'helix-23.05'
https://github.com/NixOS/nixpkgs/pull/232621 failed to build
```
