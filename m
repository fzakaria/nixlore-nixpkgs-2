From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-07-01
Date: Sat, 02 Jul 2022 15:43:39 +0000
Message-ID: <179844.c1172918311@nixpkgs.nixlore.dev>
In-Reply-To: <179844@nixpkgs.nixlore.dev>
References: <179844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179844#issuecomment-1172918311
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good spot, downgrading sqlite indeed fixes it:

Patch
```patch
--- a/pkgs/development/libraries/tracker/default.nix
+++ b/pkgs/development/libraries/tracker/default.nix
@@ -59,7 +59,14 @@ stdenv.mkDerivation rec {
   buildInputs = [
     glib
     libxml2
-    sqlite
+    (sqlite.overrideAttrs (attrs: {
+      version = "3.39.0";
+
+      src = fetchurl {
+        url = "https://sqlite.org/2022/sqlite-autoconf-3380500.tar.gz";
+        sha256 = "sha256-WvB96YK6ZY/ZGgMXDJRfmclx9pVbx53zJmVENz45hpw=";
+      };
+    }))
     icu
     libsoup
     libsoup_3

```
