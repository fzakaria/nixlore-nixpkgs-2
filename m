From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] libreoffice: xdg-open-brief.patch not needed for 7.2
Date: Thu, 19 Aug 2021 09:01:24 +0000
Message-ID: <134776.patch.4b5182477cde@nixpkgs.nixlore.dev>
In-Reply-To: <134776@nixpkgs.nixlore.dev>
References: <134776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134776/commits/4b5182477cded7e336c23171b51350c1bb4d2dd1
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/src-still/override.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/office/libreoffice/src-still/override.nix b/pkgs/applications/office/libreoffice/src-still/override.nix
index 0141b74c3890..b90a0fb5bfdc 100644
--- a/pkgs/applications/office/libreoffice/src-still/override.nix
+++ b/pkgs/applications/office/libreoffice/src-still/override.nix
@@ -7,4 +7,9 @@ attrs:
   configureFlags = attrs.configureFlags ++ [
     (lib.enableFeature kdeIntegration "kf5")
   ];
+  patches = attrs.patches ++ [ ./xdg-open-brief.patch ];
+  postPatch = attrs.postPatch + ''
+    substituteInPlace shell/source/unix/exec/shellexec.cxx \
+      --replace /usr/bin/xdg-open ${if kdeIntegration then "kde-open5" else "xdg-open"}
+  '';
 }
