From: "Jules Aguillon" <juloo.dsi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] notmuch: install the vim plugin
Date: Fri, 20 Nov 2020 19:12:38 +0000
Message-ID: <104407.patch.3451905c014d@nixpkgs.nixlore.dev>
In-Reply-To: <104407@nixpkgs.nixlore.dev>
References: <104407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104407/commits/3451905c014dd35fc566ae39722bd28f303f35e3
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the vim plugin to $out/share/vim.
It is only static files and doesn't add any dependency so it is enabled
by default. Add a `withVim` argument to override this.
---
 pkgs/applications/networking/mailreaders/notmuch/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index 7a756d5371e3..ed1b2072cdb4 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -7,6 +7,7 @@
 , ruby
 , which, dtach, openssl, bash, gdb, man
 , withEmacs ? true
+, withVim ? true
 }:
 
 with stdenv.lib;
@@ -90,6 +91,8 @@ stdenv.mkDerivation rec {
 
   postInstall = stdenv.lib.optionalString withEmacs ''
     moveToOutput bin/notmuch-emacs-mua $emacs
+  '' + optionalString withVim ''
+    make -C vim DESTDIR="$out/share/vim" prefix="" install
   '';
 
   dontGzipMan = true; # already compressed
