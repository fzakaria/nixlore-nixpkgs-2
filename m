From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Thu, 28 Apr 2022 18:00:05 +0000
Message-ID: <148618.c1112505073@nixpkgs.nixlore.dev>
In-Reply-To: <148618@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#issuecomment-1112505073
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on staging, gonna try and cross-compile gtk3. Mostly expecting that to work. If all goes well, I'd like to merge this. Any last objections here?

Edit: failed to build because the patch doesn't apply anymore, will have to look into that.

Edit 2: caused by this patch to gtk3: https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/4379, hopefully that means we can drop the whole patch here.

I dropped all the ugly patches and applied a small patch to test cross-compilation of libhandy (which depends on gtk3):

```patch
diff --git a/pkgs/development/libraries/libhandy/default.nix b/pkgs/development/libraries/libhandy/default.nix
index 38e540efd4e..e9367f30af3 100644
--- a/pkgs/development/libraries/libhandy/default.nix
+++ b/pkgs/development/libraries/libhandy/default.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
   outputs = [
     "out"
     "dev"
+  ] ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
     "devdoc"
   ] ++ lib.optionals enableGlade [
     "glade"
@@ -69,8 +70,9 @@ stdenv.mkDerivation rec {
   ];
 
   mesonFlags = [
-    "-Dgtk_doc=true"
+    "-Dgtk_doc=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
     "-Dglade_catalog=${if enableGlade then "enabled" else "disabled"}"
+    "-Dintrospection=${if (stdenv.buildPlatform == stdenv.hostPlatform) then "enabled" else "disabled"}"
   ];
 
   # Uses define_variable in pkg-config, but we still need it to use the glade output
```

Which builds fine.

I think this is a good start for better gtk3 cross support. We may have to do something about that post-install script that's now not executed anymore though.
