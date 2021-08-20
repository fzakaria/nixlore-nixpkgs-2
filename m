From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove unnecessary dontGzipMan = true
Date: Fri, 20 Aug 2021 16:08:37 +0000
Message-ID: <134963.patch.530c29e6a056@nixpkgs.nixlore.dev>
In-Reply-To: <134963@nixpkgs.nixlore.dev>
References: <134963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134963/commits/530c29e6a0569a8a9ebbaf36f7086c787fa1d091
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both packages compress the man pages with gzip, but
setup-hooks/compress-man-pages.sh correctly detects that and does not
try to compress them again.

Related to #134881, but does not depend on it.
---
 pkgs/applications/misc/vym/default.nix                       | 2 --
 pkgs/applications/networking/mailreaders/notmuch/default.nix | 2 --
 2 files changed, 4 deletions(-)

diff --git a/pkgs/applications/misc/vym/default.nix b/pkgs/applications/misc/vym/default.nix
index 9d820fc4da70..c3941e0b1b96 100644
--- a/pkgs/applications/misc/vym/default.nix
+++ b/pkgs/applications/misc/vym/default.nix
@@ -39,8 +39,6 @@ mkDerivation rec {
     install -Dm755 -t $out/share/man/man1 doc/*.1.gz
   '';
 
-  dontGzipMan = true;
-
   meta = with lib; {
     description = "A mind-mapping software";
     longDescription = ''
diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index 7b2b29033fdf..624d3240c470 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -83,8 +83,6 @@ stdenv.mkDerivation rec {
     moveToOutput bin/notmuch-emacs-mua $emacs
   '';
 
-  dontGzipMan = true; # already compressed
-
   passthru = {
     pythonSourceRoot = "notmuch-${version}/bindings/python";
     inherit version;
