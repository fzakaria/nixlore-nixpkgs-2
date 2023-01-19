From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.18.0-rc1-1 -> 1.18.2-0
Date: Thu, 19 Jan 2023 14:33:56 +0000
Message-ID: <208623.rc1081350160@nixpkgs.nixlore.dev>
In-Reply-To: <208623.rc1062991160@nixpkgs.nixlore.dev>
References: <208623@nixpkgs.nixlore.dev> <208623.rc1062991160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208623#discussion_r1081350160
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -1,16 +1,32 @@
> [...]
> +      tagsString = lib.concatStringsSep " " tags;
> +    in
> +    ''
> +      export buildFlagsArray=(
> +        -tags="${tagsString}"
> +        -ldflags='-X "main.Version=${version}" -X "main.Tags=${tagsString}"'
> +      )
> +    '';

This variant not working:
```diff
diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
index 7ba0ce7d438..c92ece7353b 100644
--- a/pkgs/applications/version-management/forgejo/default.nix
+++ b/pkgs/applications/version-management/forgejo/default.nix
@@ -12,6 +12,12 @@
 , sqliteSupport ? true
 }:

+let
+  tags = lib.optional pamSupport "pam"
+    ++ lib.optional sqliteSupport "sqlite sqlite_unlock_notify";
+  tagsString = lib.concatStringsSep " " tags;
+in
+
 buildGoPackage rec {
   pname = "forgejo";
   version = "1.18.0-1";
@@ -35,18 +41,10 @@ buildGoPackage rec {

   buildInputs = lib.optional pamSupport pam;

-  preBuild =
-    let
-      tags = lib.optional pamSupport "pam"
-        ++ lib.optional sqliteSupport "sqlite sqlite_unlock_notify";
-      tagsString = lib.concatStringsSep " " tags;
-    in
-    ''
-      export buildFlagsArray=(
-        -tags="${tagsString}"
-        -ldflags='-X "main.Version=${version}" -X "main.Tags=${tagsString}"'
-      )
-    '';
+  ldflags = [
+    "-X main.Version=${version}"
+    "-X main.Tags=${tagsString}"
+  ];

   outputs = [ "out" "data" ];

```
