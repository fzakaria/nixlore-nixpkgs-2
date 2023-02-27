From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-icon-theme: fix cross
Date: Mon, 27 Feb 2023 16:11:11 +0000
Message-ID: <217754.c1446612733@nixpkgs.nixlore.dev>
In-Reply-To: <217754@nixpkgs.nixlore.dev>
References: <217754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217754#issuecomment-1446612733
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lets do this to ensure there's no deps

```diff
diff --git a/pkgs/data/icons/gnome-icon-theme/default.nix b/pkgs/data/icons/gnome-icon-theme/default.nix
index 239cf052ca9..664b0a0c512 100644
--- a/pkgs/data/icons/gnome-icon-theme/default.nix
+++ b/pkgs/data/icons/gnome-icon-theme/default.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation rec {
     rm -r "$out/share/locale"
   '';
 
+  # just a icon theme so the output shouldn't depend on anything
+  allowedReferences = [ ];
+
   meta = with lib; {
     description = "Collection of icons for the GNOME 2 desktop";
     homepage = "https://download.gnome.org/sources/gnome-icon-theme/";
```
