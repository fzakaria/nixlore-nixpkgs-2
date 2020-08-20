From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.lablgtk3: propagate gtk3
Date: Thu, 20 Aug 2020 11:03:38 +0000
Message-ID: <95849.c677528654@nixpkgs.nixlore.dev>
In-Reply-To: <95849@nixpkgs.nixlore.dev>
References: <95849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95849#issuecomment-677528654
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, it affects all dependents of `lablgtk3`. I think we could propagage `gtk3` :
```diff
--- c/pkgs/development/ocaml-modules/lablgtk3/default.nix
+++ i/pkgs/development/ocaml-modules/lablgtk3/default.nix
@@ -12,8 +12,7 @@ buildDunePackage rec {
   };
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ gtk3 ];
-  propagatedBuildInputs = [ cairo2 ];
+  propagatedBuildInputs = [ gtk3 cairo2 ];
 
   meta = {
     description = "OCaml interface to GTK 3";
```
