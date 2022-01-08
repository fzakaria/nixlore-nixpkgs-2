From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/etcd: refactor, tests and bumps
Date: Sat, 08 Jan 2022 01:50:36 +0000
Message-ID: <146331.rc780616998@nixpkgs.nixlore.dev>
In-Reply-To: <146331.patch.d6f128ca27b4@nixpkgs.nixlore.dev>
References: <146331@nixpkgs.nixlore.dev> <146331.patch.d6f128ca27b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146331#discussion_r780616998
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/etcd.nix b/nixos/tests/etcd.nix
> @@ -10,6 +10,7 @@ import ./make-test-python.nix ({ pkgs, ... } : {
>    nodes = {
>      node = { ... }: {
>        services.etcd.enable = true;
> +      services.etcd.package = pkgs.etcd_3_4;

Rather than changing it here the top level default should be changed.

```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2cfaab8fe07..9f871cfcc0b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20935,7 +20935,7 @@ with pkgs;
     gn = gn1924;
   };
 
-  etcd = etcd_3_3;
+  etcd = etcd_3_5;
   etcd_3_3 = callPackage ../servers/etcd/3.3.nix { };
   etcd_3_4 = callPackage ../servers/etcd/3.4.nix { };
 
```
