From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: init at 0.17.0
Date: Mon, 02 Oct 2023 08:28:49 +0000
Message-ID: <258341.c1742602627@nixpkgs.nixlore.dev>
In-Reply-To: <258341@nixpkgs.nixlore.dev>
References: <258341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258341#issuecomment-1742602627
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following fixes the issue I mentioned above.

```diff
diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index cf36437728eb..e70b4ed5c812 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -11,6 +11,7 @@
   nspr,
   nss,
   systemd,
+  wrapGAppsHook,
   ...
 }:
 stdenv.mkDerivation rec {
@@ -22,7 +23,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-VULbXA08okJdX8ItBa4eukENw2zZM2iObbnOXvXhXnY=";
   };
 
-  nativeBuildInputs = [autoPatchelfHook dpkg makeWrapper];
+  nativeBuildInputs = [autoPatchelfHook dpkg makeWrapper wrapGAppsHook];
 
   buildInputs = [
     alsa-lib
@@ -44,6 +45,7 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
+    wrapGApp "$out/opt/Bruno/bruno"
     ln -s "$out/opt/Bruno/bruno" "$out/bin/bruno"
     substituteInPlace "$out/share/applications/bruno.desktop" \
       --replace "/opt/Bruno/bruno" "$out/bin/bruno"
```

I'm not 100 % sure this is how that problem should be fixed, but I know that adding `wrapGAppsHook` alone won't do it, because it only searches the `bin` and `libexec` folders (see https://github.com/NixOS/nixpkgs/issues/247926).
