From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] thunderbird-bin: do not depend on libcanberra-gtk
Date: Tue, 23 Jun 2020 15:50:52 +0000
Message-ID: <91366.patch.7192c63c0ca8@nixpkgs.nixlore.dev>
In-Reply-To: <91366@nixpkgs.nixlore.dev>
References: <91366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91366/commits/7192c63c0ca8d4c6e3414cb214b1ac5055deeb1c
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libxul only needs libcanberra.so.0

https://github.com/mozilla/gecko-dev/blob/3dc26ddcf361bd2fd82f6ccd97999adede522a23/widget/gtk/nsSound.cpp#L158
---
 .../networking/mailreaders/thunderbird-bin/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
index 771128058601..f5ba2f72dc43 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
@@ -27,7 +27,7 @@
 , libXrender
 , libXt
 , libxcb
-, libcanberra-gtk2
+, libcanberra
 , libgnome
 , libgnomeui
 , gnome3
@@ -107,7 +107,7 @@ stdenv.mkDerivation {
       libXrender
       libXt
       libxcb
-      libcanberra-gtk2
+      libcanberra
       libgnome
       libgnomeui
       libGLU libGL
