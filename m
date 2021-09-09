From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] helm: remove buildPhase
Date: Thu, 09 Sep 2021 01:17:35 +0000
Message-ID: <137146.patch.3be85746c344@nixpkgs.nixlore.dev>
In-Reply-To: <137146@nixpkgs.nixlore.dev>
References: <137146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137146/commits/3be85746c344e26d330c2a6da6d79cb347a94071
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the default is adequate since using `make install` during installPhase will
build the remaining targets anyway.
---
 pkgs/applications/audio/helm/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/audio/helm/default.nix b/pkgs/applications/audio/helm/default.nix
index 6ffaf9feef74..a630bcd18923 100644
--- a/pkgs/applications/audio/helm/default.nix
+++ b/pkgs/applications/audio/helm/default.nix
@@ -44,11 +44,6 @@
     sed -i "s|/usr/share/|$out/share/|" src/common/load_save.cpp
   '';
 
-  buildPhase = ''
-    make lv2
-    make standalone
-  '';
-
   installPhase = ''
    make DESTDIR="$out" install
   '';
