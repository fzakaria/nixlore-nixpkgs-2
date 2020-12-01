From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotify-server NixOS test fails
Date: Tue, 01 Dec 2020 00:54:17 +0000
Message-ID: <105472.c736146181@nixpkgs.nixlore.dev>
In-Reply-To: <105472@nixpkgs.nixlore.dev>
References: <105472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105472#issuecomment-736146181
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Narrowed it down to the `packr` command, noticed the AUR build sets `trimpath` after it runs.

```diff
diff --git a/pkgs/servers/gotify/default.nix b/pkgs/servers/gotify/default.nix
index a7fb1d0e7e5..ed5dfb8a79e 100644
--- a/pkgs/servers/gotify/default.nix
+++ b/pkgs/servers/gotify/default.nix
@@ -20,12 +20,6 @@ buildGoModule rec {
     sha256 = import ./source-sha.nix;
   };
 
-  # With `allowGoReference = true;`, `buildGoModule` adds the `-trimpath`
-  # argument for Go builds which apparently breaks the UI like this:
-  #
-  #   server[780]: stat /var/lib/private/ui/build/index.html: no such file or directory
-  allowGoReference = true;
-
   vendorSha256 = import ./vendor-sha.nix;
 
   doCheck = false;
@@ -35,7 +29,10 @@ buildGoModule rec {
   ui = callPackage ./ui.nix { };
 
   preBuild = ''
-    cp -r ${ui}/libexec/gotify-ui/deps/gotify-ui/build ui/build && go run hack/packr/packr.go
+    cp -r ${ui}/libexec/gotify-ui/deps/gotify-ui/build ui/build
+    export GOFLAGS="-mod=vendor"
+    go run hack/packr/packr.go
+    export GOFLAGS="$GOFLAGS -trimpath"
   '';
 
   passthru = {
```
