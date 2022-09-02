From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Fri, 02 Sep 2022 15:52:10 +0000
Message-ID: <187303.c1235659245@nixpkgs.nixlore.dev>
In-Reply-To: <187303@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#issuecomment-1235659245
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kranzes I found out how to overcome the issues with the file explorer with a new patch:

```diff
diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
index 646751b0577..89f38ce03e5 100644
--- a/pkgs/applications/graphics/displaycal/default.nix
+++ b/pkgs/applications/graphics/displaycal/default.nix
@@ -11,6 +11,8 @@
 , distro
 , makeWrapper
 , argyllcms
+, gtk3
+, gsettings-desktop-schemas
 }:
 
 buildPythonApplication rec {
@@ -53,8 +55,9 @@ buildPythonApplication rec {
 
     for binary in "$out/bin/"*; do
       wrapProgram "$binary" \
+        --prefix PATH : "${lib.makeBinPath [ argyllcms ]}" \
         --prefix PYTHONPATH : "$PYTHONPATH" \
-        --prefix PATH : ${lib.makeBinPath [ argyllcms ]}
+        --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}"
     done
   '';
```
