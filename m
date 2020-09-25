From: "Dan Callahan" <dan.callahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digikam: fix broken icons
Date: Fri, 25 Sep 2020 20:54:12 +0000
Message-ID: <98795.patch.afec4b31bd93@nixpkgs.nixlore.dev>
In-Reply-To: <98795@nixpkgs.nixlore.dev>
References: <98795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98795/commits/afec4b31bd93f2311cc295057ee1c35233a4d7f8
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensures that the Breeze icon theme is available to digikam.
Without this, digikam breaks in strange ways.

Fixes #65322
Fixes #78225
---
 pkgs/applications/graphics/digikam/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/digikam/default.nix b/pkgs/applications/graphics/digikam/default.nix
index 2c0dbd5f3f0a..5e9305a71b26 100644
--- a/pkgs/applications/graphics/digikam/default.nix
+++ b/pkgs/applications/graphics/digikam/default.nix
@@ -45,6 +45,7 @@
 , hugin
 , gnumake
 
+, breeze-icons
 , oxygen
 }:
 
@@ -94,6 +95,7 @@ mkDerivation rec {
     kwidgetsaddons
     kxmlgui
 
+    breeze-icons
     marble
     oxygen
     threadweaver
