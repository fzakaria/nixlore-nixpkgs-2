From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nicotine-plus: fix "Cannot find GTK 3" bug
Date: Sat, 12 Nov 2022 17:35:49 +0000
Message-ID: <200906.patch.f4ebf395f504@nixpkgs.nixlore.dev>
In-Reply-To: <200906@nixpkgs.nixlore.dev>
References: <200906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200906/commits/f4ebf395f504f12d24fe246bc62cdcaefea3ea34
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/soulseek/nicotine-plus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
index ec56ed0464ca..c6aa631f5a8f 100644
--- a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
+++ b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "sha256-swFNFw2a5PXwBkh0FBrCy5u3m5gErq29ZmWhMP7MpmQ=";
   };
 
-  nativeBuildInputs = [ gettext wrapGAppsHook ];
+  nativeBuildInputs = [ gettext wrapGAppsHook gobject-introspection ];
 
   propagatedBuildInputs = [
     gdk-pixbuf
