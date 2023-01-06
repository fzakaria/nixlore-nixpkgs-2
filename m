From: "piousdeer" <piousdeer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Fri, 06 Jan 2023 16:08:59 +0000
Message-ID: <189091.c1373843385@nixpkgs.nixlore.dev>
In-Reply-To: <189091@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#issuecomment-1373843385
X-GitHub-Login: piousdeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar would a small patch in extensionOverrides.nix be preferred to packaging this extension separately? With the following overlay the extension works just fine for me.
```nix
final: prev: {
  gnomeExtensions = prev.gnomeExtensions // {
    pano = prev.gnomeExtensions.pano.overrideAttrs (oldAttrs: {
      patches = [
        (final.substituteAll {
          src = ./pano.patch;
          gda_path = "${final.libgda}/lib/girepository-1.0";
          gsound_path = "${final.gsound}/lib/girepository-1.0";
        })
      ];
    });
  };
}
```
```patch
diff --git a/extension.js b/extension.js
index 26561f2..01209e7 100644
--- a/extension.js
+++ b/extension.js
@@ -1,3 +1,5 @@
+imports.gi.GIRepository.Repository.prepend_search_path('@gda_path@')
+imports.gi.GIRepository.Repository.prepend_search_path('@gsound_path@')
 
 try {
 
```
