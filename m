From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: murmur: skip build qt5 libraries
Date: Tue, 25 Aug 2020 19:55:08 +0000
Message-ID: <96305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96305
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When building the murmur package, the qt5 libraries are prebuilding.
How can I skip prebuilding qt5 libraries?

**Temporary solution**
Replace `qt5.mkDerivation` to `stdenv.mkDerivation`:
```
diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 8490c0509a1..4b4cbac79bf 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -16,7 +16,7 @@ assert iceSupport -> zeroc-ice != null;

 with stdenv.lib;
 let
-  generic = overrides: source: qt5.mkDerivation (source // overrides // {
+  generic = overrides: source: stdenv.mkDerivation (source // overrides // {
     pname = overrides.type;
     version = source.version;
```
cc @flokli @greizgh @Infinisil @mmahut @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96305
