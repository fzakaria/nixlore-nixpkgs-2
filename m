From: "Victor Fuentes" <vmfuentes64@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] calamares-cd: default supporting all locales
Date: Mon, 26 Sep 2022 14:35:24 +0000
Message-ID: <193041.patch.f4e541427e33@nixpkgs.nixlore.dev>
In-Reply-To: <193041@nixpkgs.nixlore.dev>
References: <193041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193041/commits/f4e541427e33c16c7e574c3b5606d214e7a981c9
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/cd-dvd/installation-cd-graphical-calamares.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix
index 8a6d30d1801a..288cbc94a321 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix
@@ -16,5 +16,10 @@ in
     calamares-nixos-extensions
     # Needed for calamares QML module packagechooserq
     libsForQt5.full
+    # Get list of locales
+    glibcLocales
   ];
+
+  # Support choosing from any locale
+  i18n.supportedLocales = [ "all" ];
 }
