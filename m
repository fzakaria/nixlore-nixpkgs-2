From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Wed, 28 Jun 2023 18:07:20 +0000
Message-ID: <223593.c1611862304@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1611862304
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm but ofborg is complaining, I'm going to take a look once I'm at my laptop again.

Yes, strange. I got similar errors too when trying to build with `nixpkgs-review` first, I thought it was an issue on my end. But it worked great directly in my nixcfg...

```
       … while calling 'mkAttrOverridable'

         at /home/omega/.cache/nixpkgs-review/pr-223593-4/nixpkgs/lib/customisation.nix:185:33:

          184|       pkgs = f origArgs;
          185|       mkAttrOverridable = name: _: makeOverridable (newArgs: (f newArgs).${name}) origArgs;
             |                                 ^
          186|     in

       … from call site

         at /home/omega/.cache/nixpkgs-review/pr-223593-4/nixpkgs/lib/customisation.nix:185:36:

          184|       pkgs = f origArgs;
          185|       mkAttrOverridable = name: _: makeOverridable (newArgs: (f newArgs).${name}) origArgs;
             |                                    ^
          186|     in

       … while calling 'makeOverridable'

         at /home/omega/.cache/nixpkgs-review/pr-223593-4/nixpkgs/lib/customisation.nix:72:24:

           71|   */
           72|   makeOverridable = f: origArgs:
             |                        ^
           73|     let

       … from call site

         at /home/omega/.cache/nixpkgs-review/pr-223593-4/nixpkgs/lib/customisation.nix:74:16:

           73|     let
           74|       result = f origArgs;
             |                ^
           75|

       … while calling anonymous lambda

         at /home/omega/.cache/nixpkgs-review/pr-223593-4/nixpkgs/lib/customisation.nix:185:53:

          184|       pkgs = f origArgs;
          185|       mkAttrOverridable = name: _: makeOverridable (newArgs: (f newArgs).${name}) origArgs;
             |                                                     ^
          186|     in

       … from call site

         at /home/omega/.cache/nixpkgs-review/pr-223593-4/nixpkgs/pkgs/applications/editors/jetbrains/default.nix:344:15:

          343|
          344|   dataspell = buildDataSpell rec {
             |               ^
          345|     pname = "dataspell";

       … while calling 'buildDataSpell'

         at /home/omega/.cache/nixpkgs-review/pr-223593-4/nixpkgs/pkgs/applications/editors/jetbrains/default.nix:102:22:

          101|
          102|     buildDataSpell = { pname, version, src, license, description, wmClass, ... }:
             |                      ^
          103|       (mkJetBrainsProduct {

       error: function 'anonymous lambda' called without required argument 'buildNumber'

       at /home/omega/.cache/nixpkgs-review/pr-223593-4/nixpkgs/pkgs/applications/editors/jetbrains/linux.nix:19:1:

           18|
           19| { pname
             | ^
           20| , product
```
