From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: fix updateScript 5th attempt
Date: Wed, 20 Oct 2021 14:47:54 +0000
Message-ID: <142358.r784601403@nixpkgs.nixlore.dev>
In-Reply-To: <142358@nixpkgs.nixlore.dev>
References: <142358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142358#pullrequestreview-784601403
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works perfectly! Thanks.

PS: the diff:
```patch
diff --git a/pkgs/applications/networking/cluster/fluxcd/default.nix b/pkgs/applications/networking/cluster/fluxcd/default.nix
index a2b61a66e11..c55e2c68465 100644
--- a/pkgs/applications/networking/cluster/fluxcd/default.nix
+++ b/pkgs/applications/networking/cluster/fluxcd/default.nix
@@ -1,9 +1,9 @@
 { lib, buildGoModule, fetchFromGitHub, fetchzip, installShellFiles }:

 let
-  version = "0.18.3";
-  sha256 = "0nvvjc0ml1irn7vxyq4m43qimp128cx8hczk21y5m39i2rg4yzx4";
-  manifestsSha256 = "1qgw9ij0b85vvdx03wmbbwanhq1hf69wphy58lsqwf33rdq0bb1m";
+  version = "0.19.0";
+  sha256 = "02a6rjyd4p9kbcxyrrxddvcrclr6cpa32bwghw198a0rkx4xwnx2";
+  manifestsSha256 = "0hdj44di6yk6pgvx6yy6pcc26r1v3bd9rax68i4dj27snyyfc067";

   manifests = fetchzip {
     url = "https://github.com/fluxcd/flux2/releases/download/v${version}/manifests.tar.gz";
@@ -23,7 +23,7 @@ buildGoModule rec {
     inherit sha256;
   };

-  vendorSha256 = "0vgi5cnvmc98xa2ibpgvvqlc90hf3gj3v17yqncid596ig3dnqsc";
+  vendorSha256 = "sha256-OcHJPmms+3QR0ETQqtOcTbhu7Wtwo+O4WSbNUOTmvxc=";

   nativeBuildInputs = [ installShellFiles ];
```

Reviewed-by: ymatsiuk <ymatsiuk@users.noreply.github.com>
