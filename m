From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeoffice: error: Values in list must not contain semicolons!
Date: Wed, 02 Mar 2022 13:37:42 +0000
Message-ID: <162485.c1056940752@nixpkgs.nixlore.dev>
In-Reply-To: <162485@nixpkgs.nixlore.dev>
References: <162485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162485#issuecomment-1056940752
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build --show-trace --option sandbox true -K -A freeoffice
error: Values in list must not contain semicolons!

       … while evaluating 'renderList'

       at /alt/nixpkgs/pkgs/build-support/make-desktopitem/default.nix:52:16:

           51|   # Technically, it's possible to escape semicolons in values with \;, but this is currently not implemented.
           52|   renderList = value:
             |                ^
           53|     if !builtins.isList value then throw "Value must be a list!"

       … from call site

       at /alt/nixpkgs/pkgs/build-support/make-desktopitem/default.nix:76:18:

           75|     "Actions" = renderList (builtins.attrNames actions);
           76|     "MimeType" = renderList mimeTypes;
             |                  ^
           77|     "Categories" = renderList categories;

       … while evaluating the attribute 'MimeType'

       at /alt/nixpkgs/pkgs/build-support/make-desktopitem/default.nix:76:5:

           75|     "Actions" = renderList (builtins.attrNames actions);
           76|     "MimeType" = renderList mimeTypes;
             |     ^
           77|     "Categories" = renderList categories;

       … while evaluating 'renderLine'

       at /alt/nixpkgs/pkgs/build-support/make-desktopitem/default.nix:90:22:

           89|   # need to be escaped. There are currently none in nixpkgs though, so this is OK.
           90|   renderLine = name: value: if value != null then "${name}=${value}" else null;
             |                      ^
           91|

       … from call site

       at /alt/nixpkgs/lib/attrsets.nix:259:16:

          258|   mapAttrsToList = f: attrs:
          259|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
          260|

       … while evaluating anonymous lambda

       at /alt/nixpkgs/lib/attrsets.nix:259:10:

          258|   mapAttrsToList = f: attrs:
          259|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
          260|

       … from call site

       … while evaluating anonymous lambda

       at /alt/nixpkgs/pkgs/build-support/make-desktopitem/default.nix:97:25:

           96|       (lib.mapAttrsToList renderLine)
           97|       (builtins.filter (v: !isNull v))
             |                         ^
           98|       (builtins.concatStringsSep "\n")

       … from call site

       … while evaluating 'reverseApply'

       at /alt/nixpkgs/lib/trivial.nix:62:27:

           61|   pipe = val: functions:
           62|     let reverseApply = x: f: f x;
             |                           ^
           63|     in builtins.foldl' reverseApply val functions;

       … from call site

       at /alt/nixpkgs/lib/trivial.nix:63:8:

           62|     let reverseApply = x: f: f x;
           63|     in builtins.foldl' reverseApply val functions;
             |        ^
           64|

       … while evaluating 'pipe'

       at /alt/nixpkgs/lib/trivial.nix:61:15:

           60|   */
           61|   pipe = val: functions:
             |               ^
           62|     let reverseApply = x: f: f x;

       … from call site

       at /alt/nixpkgs/pkgs/build-support/make-desktopitem/default.nix:95:5:

           94|   renderSection = sectionName: attrs:
           95|     lib.pipe attrs [
             |     ^
           96|       (lib.mapAttrsToList renderLine)

       … while evaluating 'renderSection'

       at /alt/nixpkgs/pkgs/build-support/make-desktopitem/default.nix:94:32:

           93|   # Null values are intentionally left out.
           94|   renderSection = sectionName: attrs:
             |                                ^
           95|     lib.pipe attrs [

       … from call site

       at /alt/nixpkgs/pkgs/build-support/make-desktopitem/default.nix:105:25:

          104|
          105|   mainSectionRendered = renderSection "Desktop Entry" mainSection;
             |                         ^
          106|

       … while evaluating the attribute 'text' of the derivation 'freeoffice-planmaker.desktop'

       at /alt/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'desktopItems' of the derivation 'freeoffice-2018.982'

       at /alt/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let
```
