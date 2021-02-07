From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: fix internal build version
Date: Sun, 07 Feb 2021 14:43:53 +0000
Message-ID: <112104.rc571627614@nixpkgs.nixlore.dev>
In-Reply-To: <112104.patch.bce3b161c095@nixpkgs.nixlore.dev>
References: <112104@nixpkgs.nixlore.dev> <112104.patch.bce3b161c095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112104#discussion_r571627614
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nebula/default.nix b/pkgs/tools/networking/nebula/default.nix
> @@ -17,7 +17,7 @@ buildGoModule rec {
>  
>    subPackages = [ "cmd/nebula" "cmd/nebula-cert" ];
>  
> -  buildFlagsArray = [ "-ldflags='-X main.Build=${version}'" ];
> +  buildFlagsArray = [ "-ldflags=" "-X main.Build=${version}" ];

This is exactly the same as

```suggestion
  buildFlagsArray = [ "-ldflags= -X main.Build=${version}" ];
```

which is why it works.

The previous version passed literal single quotes to ldflags as can be demonstrated by the following patch:

```patch
--- a/pkgs/tools/networking/nebula/default.nix
+++ b/pkgs/tools/networking/nebula/default.nix
@@ -19,6 +19,13 @@ buildGoModule rec {
 
   buildFlagsArray = [ "-ldflags='-X main.Build=${version}'" ];
 
+  preConfigure = ''
+    i=0
+    for x in "''${buildFlagsArray[@]}"; do
+      echo "buildFlagsArray $((i++)) --------> $x"
+    done
+  '';
+
   meta = with lib; {
     description = "A scalable overlay networking tool with a focus on performance, simplicity and security";
     longDescription = ''
```

It will print:

```
buildFlagsArray 0 --------> -ldflags='-X main.Build=1.3.0'
```

See https://github.com/NixOS/nixpkgs/issues/112054#issuecomment-774683550 for more info why `buildFlagsArray` is misleading.
