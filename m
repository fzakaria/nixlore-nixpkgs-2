From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claws-mail-gtk3: re-enable fancy plugin
Date: Tue, 02 Mar 2021 17:30:31 +0000
Message-ID: <114871.patch.e5c38a07d3a1@nixpkgs.nixlore.dev>
In-Reply-To: <114871@nixpkgs.nixlore.dev>
References: <114871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114871/commits/e5c38a07d3a16f5ca9d308e20293d7481f9c805f
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was inadvertently disabled by #113663.
---
 .../applications/networking/mailreaders/claws-mail/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
index a9cea58902a1..6dc4ebea6792 100644
--- a/pkgs/applications/networking/mailreaders/claws-mail/default.nix
+++ b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
@@ -34,6 +34,7 @@
 , enablePluginBsfilter ? true
 , enablePluginClamd ? true
 , enablePluginDillo ? true
+, enablePluginFancy ? useGtk3, libsoup, webkitgtk
 , enablePluginFetchInfo ? true
 , enablePluginLibravatar ? enablePluginRavatar
 , enablePluginLitehtmlViewer ? true, gumbo
@@ -87,6 +88,7 @@ let
     { flags = [ "dbus" ]; enabled = enableDbus; deps = [ dbus dbus-glib ]; }
     { flags = [ "dillo-plugin" ]; enabled = enablePluginDillo; }
     { flags = [ "enchant" ]; enabled = enableEnchant; deps = [ enchant ]; }
+    { flags = [ "fancy-plugin" ]; enabled = enablePluginFancy; deps = [ libsoup webkitgtk ]; }
     { flags = [ "fetchinfo-plugin" ]; enabled = enablePluginFetchInfo; }
     { flags = [ "gnutls" ]; enabled = enableGnuTLS; deps = [ gnutls ]; }
     { flags = [ "ldap" ]; enabled = enableLdap; deps = [ openldap ]; }
@@ -153,7 +155,6 @@ in stdenv.mkDerivation rec {
       "--disable-jpilot"   # Missing jpilot library
 
       "--disable-gdata-plugin" # Complains about missing libgdata, even when provided
-      "--disable-fancy-plugin" # Missing libwebkit-1.0 library
     ] ++
     (map (feature: map (flag: strings.enableFeature feature.enabled flag) feature.flags) features);
 
