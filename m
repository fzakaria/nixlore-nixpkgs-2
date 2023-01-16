From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorless: init at 109
Date: Mon, 16 Jan 2023 09:27:00 +0000
Message-ID: <210866.rc1071008431@nixpkgs.nixlore.dev>
In-Reply-To: <210866.rc1070933937@nixpkgs.nixlore.dev>
References: <210866@nixpkgs.nixlore.dev> <210866.rc1070933937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210866#discussion_r1071008431
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colorless/default.nix b/pkgs/tools/misc/colorless/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    url = "http://software.kimmo.suominen.com/${pname}-${version}.tar.gz";
> +    sha256 = "039a140fa11cf153cc4d03e4f753b7ff142cab88ff116b7600ccf9edee81927c";
> +  };
> +
> +  makeFlags = [
> +    "TOOLPATH=${coreutils}/bin:${gnused}/bin:${less}/bin"
> +    "PREFIX=${placeholder "out"}"
> +    "SHELL=${dash}/bin/dash"

```diff
diff --git a/pkgs/tools/misc/colorless/default.nix b/pkgs/tools/misc/colorless/default.nix
index f8c37b4d157..97a34219cf9 100644
--- a/pkgs/tools/misc/colorless/default.nix
+++ b/pkgs/tools/misc/colorless/default.nix
@@ -2,7 +2,8 @@
 , fetchurl
 , stdenvNoCC
 , coreutils
-, dash
+, bash
+, preferredPosixShell ? "${bash}/bin/bash"
 , gnused
 , less
 }:
@@ -19,7 +20,7 @@ stdenvNoCC.mkDerivation rec {
   makeFlags = [
     "TOOLPATH=${lib.makeBinPath [ coreutils gnused less ]}"
     "PREFIX=$(out)"
-    "SHELL=${dash}/bin/dash"
+    "SHELL=${preferredPosixShell}"
   ];
 
   preInstall = ''
```
Or so. I'm not 100% sure if there's a more globally accepted name for the option.
