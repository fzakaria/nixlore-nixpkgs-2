From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune-configurator: 2.9.3 -> 3.7.1
Date: Wed, 05 Apr 2023 00:40:43 +0000
Message-ID: <223745.c1496772982@nixpkgs.nixlore.dev>
In-Reply-To: <223745@nixpkgs.nixlore.dev>
References: <223745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223745#issuecomment-1496772982
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM overall

What do you think of setting the default [dune version to "3" here]( 
https://github.com/NixOS/nixpkgs/blob/58873ca7f157b5ae17cc69ba6436cecc76a18694/pkgs/build-support/ocaml/dune.nix#L6)?

```diff
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -3,7 +3,7 @@
 { pname, version, nativeBuildInputs ? [], enableParallelBuilding ? true, ... }@args:
 
 let Dune =
-  let dune-version = args . duneVersion or (if args.useDune2 or true then "2" else "1"); in
+  let dune-version = args . duneVersion or (if args.useDune2 or true then "3" else "1"); in
   { "1" = dune_1; "2" = dune_2; "3" = dune_3; }."${dune-version}"
 ; in
```
IIUC any package using dune2 should be already compatible with dune3
