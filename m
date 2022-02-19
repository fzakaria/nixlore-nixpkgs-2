From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo-rollouts: init at 1.1.1
Date: Sat, 19 Feb 2022 21:33:37 +0000
Message-ID: <160862.rc810539866@nixpkgs.nixlore.dev>
In-Reply-To: <160862.rc810468551@nixpkgs.nixlore.dev>
References: <160862@nixpkgs.nixlore.dev> <160862.rc810468551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160862#discussion_r810539866
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argo-rollouts/default.nix b/pkgs/applications/networking/cluster/argo-rollouts/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  vendorSha256 = "1rmw80lvs9qj2d195rvhzz8xrbx71dirv1c0grc113d18q609qwj";
> +
> +  # Disable tests since some test fail because of missing test data
> +  doCheck = false;
> +
> +  runVend = true;

Regenerate the `vendorSha256` and see if it builds the `go-modules` and package, in this case it's not needed.

```diff
diff --git a/pkgs/applications/networking/cluster/argo-rollouts/default.nix b/pkgs/applications/networking/cluster/argo-rollouts/default.nix
index 29a7111e310..8127904023c 100644
--- a/pkgs/applications/networking/cluster/argo-rollouts/default.nix
+++ b/pkgs/applications/networking/cluster/argo-rollouts/default.nix
@@ -11,13 +11,11 @@ buildGoModule rec {
     sha256 = "0qb1wbv3razwhqsv972ywfazaq73y83iw6f6qdjcbwwfwsybig21";
   };
 
-  vendorSha256 = "1rmw80lvs9qj2d195rvhzz8xrbx71dirv1c0grc113d18q609qwj";
+  vendorSha256 = "00ic1nn3wgg495x2170ik1d1cha20b4w89j9jclq8p0b3nndv0c0";
 
   # Disable tests since some test fail because of missing test data
   doCheck = false;
 
-  runVend = true;
-
   subPackages = [ "cmd/rollouts-controller" "cmd/kubectl-argo-rollouts" ];
 
   meta = with lib; {
```
