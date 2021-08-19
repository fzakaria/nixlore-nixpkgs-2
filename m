From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Let's keep kde-open5 in default.nix
Date: Thu, 19 Aug 2021 09:01:28 +0000
Message-ID: <134776.patch.cc00012c9792@nixpkgs.nixlore.dev>
In-Reply-To: <134776@nixpkgs.nixlore.dev>
References: <134776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134776/commits/cc00012c97920ae49e6565375c2386f707a22db0
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/src-still/override.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/src-still/override.nix b/pkgs/applications/office/libreoffice/src-still/override.nix
index e309e800f21e..110a52ed9f96 100644
--- a/pkgs/applications/office/libreoffice/src-still/override.nix
+++ b/pkgs/applications/office/libreoffice/src-still/override.nix
@@ -8,8 +8,4 @@ attrs:
     (lib.enableFeature kdeIntegration "kf5")
   ];
   patches = [ ../xdg-open-brief.patch ];
-  postPatch = attrs.postPatch + ''
-    substituteInPlace shell/source/unix/exec/shellexec.cxx \
-      --replace /usr/bin/xdg-open ${if kdeIntegration then "kde-open5" else "xdg-open"}
-  '';
 }
