From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.janestreet: 0.15 -> 0.16
Date: Fri, 11 Aug 2023 07:28:40 +0000
Message-ID: <247022.c1674320024@nixpkgs.nixlore.dev>
In-Reply-To: <247022@nixpkgs.nixlore.dev>
References: <247022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247022#issuecomment-1674320024
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a patch to fix `torch`:

~~~
--- a/pkgs/development/ocaml-modules/torch/default.nix
+++ b/pkgs/development/ocaml-modules/torch/default.nix
@@ -57,7 +57,6 @@ buildDunePackage rec {
   preBuild = "export LIBTORCH=${torch.dev}/";

   doCheck = !stdenv.isAarch64;
-  checkPhase = "dune runtest";

   meta = with lib; {
     inherit (src.meta) homepage;
~~~
