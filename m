From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Fri, 12 Jun 2020 03:26:04 +0000
Message-ID: <89453.rc439186874@nixpkgs.nixlore.dev>
In-Reply-To: <89453.patch.95be7b25be15@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev> <89453.patch.95be7b25be15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#discussion_r439186874
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -88,6 +93,11 @@ let
>          exit 10
>        fi
>        go mod vendor
> +
> +      if [ ${vendCommand} != "false" ]; then

IIUC we can use:
```diff
diff --git i/pkgs/development/go-modules/generic/default.nix w/pkgs/development/go-modules/generic/default.nix
index 7bfeb40dd7e..41010d92ef1 100644
--- i/pkgs/development/go-modules/generic/default.nix
+++ w/pkgs/development/go-modules/generic/default.nix
@@ -92,11 +92,12 @@ let
         echo "vendor folder exists, please set 'vendorSha256=null;' or 'deleteVendor=true;' in your expression"
         exit 10
       fi
-      go mod vendor
 
       if [ ${vendCommand} != "false" ]; then
         echo running vend to rewrite vendor folder
         ${vendCommand}
+      else
+        go mod vendor
       fi
       mkdir -p vendor
 ```
