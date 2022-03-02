From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix parsed static desktop items by allowing "true" | "false"
Date: Wed, 02 Mar 2022 07:04:49 +0000
Message-ID: <162460.patch.e735ee95973e@nixpkgs.nixlore.dev>
In-Reply-To: <162460@nixpkgs.nixlore.dev>
References: <162460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162460/commits/e735ee95973e8a41eecd166e082fe735c2fca7a9
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to update the mailreader Himalaya which uses a *.desktop
file in their Git repository `cp`’d over in the build step. This
*should* be supported however, the new code from the GitHub merge
request #161374, the desktop file fails on `Terminal=true` saying the
value must be a boolean or none. This makes sense, but the way this
configuration file is parsed, `true` is not considered a boolean. This
is interesting because the `boolOrNullToString` checks for boolean type
then immediately casts to string. My quick & dirty solution is to check
if the string is specifically `true` or `false` and if so, allow it.

Additionally `nixpkgs-fmt` was ran, because these are the `nixpkgs`.
---
 .../make-desktopitem/default.nix              | 34 ++++++++++---------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/build-support/make-desktopitem/default.nix b/pkgs/build-support/make-desktopitem/default.nix
index e0a57f4aa3f6..980e9bb7b98b 100644
--- a/pkgs/build-support/make-desktopitem/default.nix
+++ b/pkgs/build-support/make-desktopitem/default.nix
@@ -6,38 +6,39 @@
 # See https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html
 { name # The name of the desktop file
 , type ? "Application"
-# version is hardcoded
+  # version is hardcoded
 , desktopName # The name of the application
 , genericName ? null
 , noDisplay ? null
 , comment ? null
 , icon ? null
-# we don't support the Hidden key - if you don't need something, just don't install it
-, onlyShowIn ? []
-, notShowIn ? []
+  # we don't support the Hidden key - if you don't need something, just don't install it
+, onlyShowIn ? [ ]
+, notShowIn ? [ ]
 , dbusActivatable ? null
 , tryExec ? null
 , exec ? null
 , path ? null
 , terminal ? null
-, actions ? {} # An attrset of [internal name] -> { name, exec?, icon? }
-, mimeTypes ? [] # The spec uses "MimeType" as singular, use plural here to signify list-ness
-, categories ? []
-, implements ? []
-, keywords ? []
+, actions ? { } # An attrset of [internal name] -> { name, exec?, icon? }
+, mimeTypes ? [ ] # The spec uses "MimeType" as singular, use plural here to signify list-ness
+, categories ? [ ]
+, implements ? [ ]
+, keywords ? [ ]
 , startupNotify ? null
 , startupWMClass ? null
 , url ? null
 , prefersNonDefaultGPU ? null
-# not supported until version 1.5, which is not supported by our desktop-file-utils as of 2022-02-23
-# , singleMainWindow ? null
-, extraConfig ? {} # Additional values to be added literally to the final item, e.g. vendor extensions
+  # not supported until version 1.5, which is not supported by our desktop-file-utils as of 2022-02-23
+  # , singleMainWindow ? null
+, extraConfig ? { } # Additional values to be added literally to the final item, e.g. vendor extensions
 }:
 let
   # FIXME: workaround until https://github.com/NixOS/nixpkgs/pull/162246 lands
-  cleanName = if lib.hasInfix " " name
-                then throw "Name must not contain spaces!"
-                else name;
+  cleanName =
+    if lib.hasInfix " " name
+    then throw "Name must not contain spaces!"
+    else name;
 
   # There are multiple places in the FDO spec that make "boolean" values actually tristate,
   # e.g. StartupNotify, where "unset" is literally defined as "do something reasonable".
@@ -45,6 +46,7 @@ let
   boolOrNullToString = value:
     if value == null then null
     else if builtins.isBool value then lib.boolToString value
+    else if value == "true" || value == "false" then value
     else throw "Value must be a boolean or null!";
 
   # Multiple values are represented as one string, joined by semicolons.
@@ -52,7 +54,7 @@ let
   renderList = value:
     if !builtins.isList value then throw "Value must be a list!"
     else if builtins.any (item: lib.hasInfix ";" item) value then throw "Values in list must not contain semicolons!"
-    else if value == [] then null
+    else if value == [ ] then null
     else builtins.concatStringsSep ";" value;
 
   # The [Desktop Entry] section of the desktop file, as an attribute set.
