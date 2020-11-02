From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pango: Import a patch to fix an issue with Pidgin
Date: Mon, 02 Nov 2020 21:27:23 +0000
Message-ID: <102534.patch.85e1dad24430@nixpkgs.nixlore.dev>
In-Reply-To: <102534@nixpkgs.nixlore.dev>
References: <102534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102534/commits/85e1dad244300024385c589cc070d960c390af06
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://issues.imfreedom.org/issue/PIDGIN-17434
     https://gitlab.gnome.org/GNOME/pango/-/issues/490
---
 pkgs/development/libraries/pango/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index e3bdba9b3b1b..a7d8af412e53 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -27,6 +27,13 @@ in stdenv.mkDerivation rec {
       url = "https://gitlab.gnome.org/GNOME/pango/commit/fe1ee773310bac83d8e5d3c062b13a51fb5fb4ad.patch";
       sha256 = "1px66g31l2jx4baaqi4md59wlmvw0ywgspn6zr919fxl4h1kkh0h";
     })
+    # Fix issue with Pango which is breaking Pidgin
+    # See https://gitlab.gnome.org/GNOME/pango/-/issues/490
+    # Remove on next release.
+    (pkgs.fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/pango/-/commit/948e0b0cb5319adfa956f08c40dd1ea85855a424.patch";
+      sha256 = "03vhqpnsq6gzvsd0sz7n5126zrp1b4kfbbfmhc1pmay3rp2ifz7w";
+    })
   ];
 
   # FIXME: docs fail on darwin
