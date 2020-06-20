From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] thunderbird-bin: remove libgnome dependency
Date: Sat, 20 Jun 2020 21:26:10 +0000
Message-ID: <91194.patch.3dd5efc40b85@nixpkgs.nixlore.dev>
In-Reply-To: <91194@nixpkgs.nixlore.dev>
References: <91194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91194/commits/3dd5efc40b85cface4089ef80abdb0424ef7bd52
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is deprecated and has been removed ages ago:

https://bugzilla.mozilla.org/show_bug.cgi?id=694570

It persists in the crash reporter for some reason but it is optional there:

https://github.com/mozilla/gecko-dev/blob/f66f5a235e7d74c29b951316f73001126a056734/toolkit/crashreporter/client/crashreporter_linux.cpp#L366-L370
---
 .../networking/mailreaders/thunderbird-bin/default.nix        | 4 ----
 pkgs/top-level/all-packages.nix                               | 4 +---
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
index f5ba2f72dc43..ba13d666ad97 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
@@ -28,8 +28,6 @@
 , libXt
 , libxcb
 , libcanberra
-, libgnome
-, libgnomeui
 , gnome3
 , libGLU, libGL
 , nspr
@@ -108,8 +106,6 @@ stdenv.mkDerivation {
       libXt
       libxcb
       libcanberra
-      libgnome
-      libgnomeui
       libGLU libGL
       nspr
       nss
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26bf33e86237..94a39c2ece3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22444,9 +22444,7 @@ in
 
   thunderbolt = callPackage ../os-specific/linux/thunderbolt {};
 
-  thunderbird-bin = callPackage ../applications/networking/mailreaders/thunderbird-bin {
-    inherit (pkgs.gnome2) libgnome libgnomeui;
-  };
+  thunderbird-bin = callPackage ../applications/networking/mailreaders/thunderbird-bin { };
 
   ticpp = callPackage ../development/libraries/ticpp { };
 
