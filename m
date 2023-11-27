From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] josm: add update script
Date: Mon, 27 Nov 2023 19:32:44 +0000
Message-ID: <246258.r1751209753@nixpkgs.nixlore.dev>
In-Reply-To: <246258@nixpkgs.nixlore.dev>
References: <246258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246258#pullrequestreview-1751209753
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes `nix-update -u josm` work

```diff
diff --git a/pkgs/applications/misc/josm/default.nix b/pkgs/applications/misc/josm/default.nix
index 1882d6411c63..1c99d8a9e6f7 100644
--- a/pkgs/applications/misc/josm/default.nix
+++ b/pkgs/applications/misc/josm/default.nix
@@ -24,6 +24,7 @@ in
 stdenv.mkDerivation rec {
   inherit pname version;
 
+  src = null; # to make `nix-update -u josm` be able to find this file
   dontUnpack = true;
 
   nativeBuildInputs = [ makeWrapper ];
@@ -43,6 +44,8 @@ stdenv.mkDerivation rec {
         --prefix LD_LIBRARY_PATH ":" '${libXxf86vm}/lib'
     '';
 
+  passthru.updateScript = ./update_script.py;
+
   meta = with lib; {
     description = "An extensible editor for OpenStreetMap";
     homepage = "https://josm.openstreetmap.de/";
```
