From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] accountsservice: Fix setting profile picture in GNOME Settings
Date: Sat, 26 Feb 2022 13:29:41 +0000
Message-ID: <161966.patch.9adfe4a6ac81@nixpkgs.nixlore.dev>
In-Reply-To: <161966@nixpkgs.nixlore.dev>
References: <161966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161966/commits/9adfe4a6ac8173d3e08348e96733f8dc6d096713
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME Settings places the picture to /tmp for AccountsService to use.
But accounts-daemon.service has PrivateTmp enabled so it cannot access it.
Let’s apply upstream patch to remove this hardening until a proper solution is implemented.
---
 pkgs/development/libraries/accountsservice/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/accountsservice/default.nix b/pkgs/development/libraries/accountsservice/default.nix
index a019a25d1860..1887060aadb3 100644
--- a/pkgs/development/libraries/accountsservice/default.nix
+++ b/pkgs/development/libraries/accountsservice/default.nix
@@ -45,6 +45,15 @@ stdenv.mkDerivation rec {
     # Do not ignore third-party (e.g Pantheon) extensions not matching FHS path scheme.
     # Fixes https://github.com/NixOS/nixpkgs/issues/72396
     ./drop-prefix-check-extensions.patch
+
+    # Work around not being able to set profile picture in GNOME Settings.
+    # https://github.com/NixOS/nixpkgs/issues/85357
+    # https://gitlab.freedesktop.org/accountsservice/accountsservice/-/issues/98
+    # https://gitlab.gnome.org/GNOME/gnome-control-center/-/issues/1629
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/1ef3add46983af875adfed5d29954cbfb184f688.patch";
+      sha256 = "N4siK4SWkwYBnFa0JJUFgahi9XBkB/nS5yc+PyH3/iM=";
+    })
   ];
 
   nativeBuildInputs = [
