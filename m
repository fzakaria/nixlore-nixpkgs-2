From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.apache-airflow: 2.2.4 -> 2.3.3
Date: Tue, 12 Jul 2022 23:41:52 +0000
Message-ID: <181234.c1182601212@nixpkgs.nixlore.dev>
In-Reply-To: <181234@nixpkgs.nixlore.dev>
References: <181234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181234#issuecomment-1182601212
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review fails to eval:

```
$ nixpkgs-review pr 181234
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/181234/head:refs/nixpkgs-review/1
$ git worktree add /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs dbe1337750f324137ca2ba78f20a3be00e16481a
Preparing worktree (detached HEAD dbe1337750f)
Updating files: 100% (31017/31017), done.
HEAD is now at dbe1337750f gh: 2.14.0 -> 2.14.1
$ nix-env --option system x86_64-darwin -f /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 6138c9bdd52329f2afac4d3d197d0b582fcd3ea7
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-darwin -f /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs -qaP --xml --out-path --show-trace --meta
error: path '/nix/store/l7c3dbl497wwz9aw5y0l4ks988bsl31c-source.drv' is not valid

       … while realising the context of path '/nix/store/6y39vrglz811h05k7ycr34nx11wjpip9-source/airflow/www/package.json'

       at /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs/pkgs/development/python-modules/apache-airflow/frontend.nix:9:36:

            8|   };
            9|   packageJSON = builtins.fromJSON (builtins.readFile "${src}/package.json");
             |                                    ^
           10|   patchedPackageJSON = builtins.toFile "package.json" (builtins.toJSON (packageJSON // additionalFields));

       … while evaluating the attribute 'meta.license'

       at /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:382:9:

          381|         version = packageJSON.version or "";
          382|         license = if packageJSON ? license then getLicenseFromSpdxId packageJSON.license else "";
             |         ^
          383|       } // (attrs.meta or {});

       … while evaluating 'toList'

       at /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs/lib/lists.nix:284:12:

          283|   */
          284|   toList = x: if isList x then x else [x];
             |            ^
          285|

       … from call site

       at /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:54:15:

           53|     hasLicense attrs &&
           54|     isUnfree (lib.lists.toList attrs.meta.license);
             |               ^
           55|

       … while evaluating 'isUnfree'

       at /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:50:14:

           49|
           50|   isUnfree = licenses: lib.lists.any (l: !l.free or true) licenses;
             |              ^
           51|

       … from call site

       at /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:54:5:

           53|     hasLicense attrs &&
           54|     isUnfree (lib.lists.toList attrs.meta.license);
             |     ^
           55|

       … while evaluating 'hasUnfreeLicense'

       at /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:52:22:

           51|
           52|   hasUnfreeLicense = attrs:
             |                      ^
           53|     hasLicense attrs &&

       … from call site

       at /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:80:5:

           79|   hasDeniedUnfreeLicense = attrs:
           80|     hasUnfreeLicense attrs &&
             |     ^
           81|     !allowUnfree &&

       … while evaluating 'hasDeniedUnfreeLicense'

       at /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:79:28:

           78|   # `allowUnfreePredicate` function.
           79|   hasDeniedUnfreeLicense = attrs:
             |                            ^
           80|     hasUnfreeLicense attrs &&

       … from call site

       at /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:329:12:

          328|     }
          329|     // (if hasDeniedUnfreeLicense attrs && !(hasAllowlistedLicense attrs) then
             |            ^
          330|       { valid = "no"; reason = "unfree"; errormsg = "has an unfree license (‘${showLicense attrs.meta.license}’)"; }

       … while evaluating 'checkValidity'

       at /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:321:19:

          320|   # Along with a boolean flag for each reason
          321|   checkValidity = attrs:
             |                   ^
          322|     {

       … from call site

       at /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:353:18:

          352|   assertValidity = { meta, attrs }: let
          353|       validity = checkValidity attrs;
             |                  ^
          354|     in validity // {

       … while evaluating 'assertValidity'

       at /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs/pkgs/stdenv/generic/check-meta.nix:352:20:

          351|
          352|   assertValidity = { meta, attrs }: let
             |                    ^
          353|       validity = checkValidity attrs;

       … from call site

       at /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:403:14:

          402|
          403|   validity = checkMeta { inherit meta attrs; };
             |              ^
          404|

       … while evaluating the attribute 'postInstall' of the derivation 'python3.10-apache-airflow-2.3.3'

       at /Users/smancill/.cache/nixpkgs-review/pr-181234-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while querying the derivation named 'apache-airflow-2.3.3'
https://github.com/NixOS/nixpkgs/pull/181234 failed to build
$ git worktree prune
```
