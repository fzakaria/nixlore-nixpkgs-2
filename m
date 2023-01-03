From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] androidenv: Support deploying multiple packages in one derivation
Date: Tue, 03 Jan 2023 16:13:31 +0000
Message-ID: <208380.rc1060736139@nixpkgs.nixlore.dev>
In-Reply-To: <208380.rc1060187264@nixpkgs.nixlore.dev>
References: <208380@nixpkgs.nixlore.dev> <208380.rc1060187264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208380#discussion_r1060736139
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
> @@ -0,0 +1,58 @@
> [...]
> +in
> +stdenv.mkDerivation ({
> +  pname = lib.concatMapStringsSep "-" (package: package.name) sortedPackages;
> +  version = lib.concatMapStringsSep "-" (package: package.revision) sortedPackages;
> +  src = map (package:
> +    if os != null && builtins.hasAttr os package.archives then package.archives.${os} else package.archives.all
> +  ) packages;
> +  buildInputs = [ unzip ] ++ buildInputs;

do you mean something like this?
```
diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
index 96eebe2bc95..ff38e241bff 100644
--- a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
+++ b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
@@ -6,12 +6,13 @@ let
   sortedPackages = builtins.sort (x: y: builtins.lessThan x.name y.name) packages;
 in
 stdenv.mkDerivation ({
+  inherit buildInputs;
   pname = lib.concatMapStringsSep "-" (package: package.name) sortedPackages;
   version = lib.concatMapStringsSep "-" (package: package.revision) sortedPackages;
   src = map (package:
     if os != null && builtins.hasAttr os package.archives then package.archives.${os} else package.archives.all
   ) packages;
-  buildInputs = [ unzip ] ++ buildInputs;
+  nativeBuildInputs = [ unzip ];
   preferLocalBuild = true;

   unpackPhase = ''
```

it's not working! it gives me
```
unpacking source archive /nix/store/vhz1z6l82145m206kxh9m0k60cncr9ij-platform-tools_r33.0.3-linux.zip
do not know how to unpack source archive /nix/store/vhz1z6l82145m206kxh9m0k60cncr9ij-platform-tools_r33.0.3-linux.zip
```
