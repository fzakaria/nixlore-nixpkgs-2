From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epilys-bb: init at unstable-2020-12-04
Date: Sun, 04 Jun 2023 01:08:52 +0000
Message-ID: <235799.rc1216013309@nixpkgs.nixlore.dev>
In-Reply-To: <235799.patch.626bf2b598ff@nixpkgs.nixlore.dev>
References: <235799@nixpkgs.nixlore.dev> <235799.patch.626bf2b598ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235799#discussion_r1216013309
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/epilys-bb/default.nix b/pkgs/tools/system/epilys-bb/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  cargoHash = "sha256-lVxdTv5H0AGpLZFi1z5XNIjKbMYhp5k3ipw54YCw62s=";
> +
> +  meta = with lib; {
> +    description = "clean simple fast process viewer";
> +    homepage = "https://nessuent.xyz/bb.html";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ cafkafk ];
> +  };

Does not compile/work on `darwin`.
See https://github.com/epilys/bb/issues/3#issuecomment-546596190

```suggestion
    platforms = platforms.linux;
  };
```

and `aarch64-linux` fails due to https://github.com/epilys/bb/commit/c903d4c2975509299fd3d2600a0c4c2102f445d0 missing from v0.4.3

You could either only list `x86_64-linux` in `meta.platform`, essentially preventing this to be built on `aarch64-linux`

```suggestion
    platforms = [ "x86_64-linux" ];
  };
```

Or init at an "unreleased" "unstable" [commit](https://github.com/epilys/bb/commit/c903d4c2975509299fd3d2600a0c4c2102f445d0) instead of v0.4.3:

```patch
diff --git a/pkgs/tools/system/epilys-bb/default.nix b/pkgs/tools/system/epilys-bb/default.nix
index e6e9281d33e..7d490f529c3 100644
--- a/pkgs/tools/system/epilys-bb/default.nix
+++ b/pkgs/tools/system/epilys-bb/default.nix
@@ -1,17 +1,17 @@
 { lib, stdenv, fetchFromGitHub, rustPlatform, installShellFiles }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "epilys-bb";
-  version = "0.4.3";
+  version = "unstable-2020-12-04";
 
   src = fetchFromGitHub {
     owner = "epilys";
     repo = "bb";
-    rev = "${version}";
-    hash = "sha256-ZIm7JMSZ6HY3Po71rfnRkBzSb9k2d89ldfojffh39+4=";
+    rev = "c903d4c2975509299fd3d2600a0c4c2102f445d0";
+    hash = "sha256-KOXK+1arUWtu/QU7dwXhojIM0faMtwNN3AqVbofq1lY=";
   };
 
-  cargoHash = "sha256-lVxdTv5H0AGpLZFi1z5XNIjKbMYhp5k3ipw54YCw62s=";
+  cargoHash = "sha256-+aCMwKOg+3HDntG14gjJLec8XD51wuTyYyzLjuW6lbY=";
 
   meta = with lib; {
     description = "clean simple fast process viewer";
```
