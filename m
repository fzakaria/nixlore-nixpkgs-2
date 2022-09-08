From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] gnome-console: Fix build with Nautilus 43
Date: Thu, 08 Sep 2022 00:04:36 +0000
Message-ID: <190218.patch.6d0a013060ae@nixpkgs.nixlore.dev>
In-Reply-To: <190218@nixpkgs.nixlore.dev>
References: <190218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190218/commits/6d0a013060ae4c9119cdc7848899e982c29648c6
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/gnome-console/default.nix           | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/gnome-console/default.nix b/pkgs/applications/terminal-emulators/gnome-console/default.nix
index 790aa1725923..92bf1749e80e 100644
--- a/pkgs/applications/terminal-emulators/gnome-console/default.nix
+++ b/pkgs/applications/terminal-emulators/gnome-console/default.nix
@@ -36,6 +36,13 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.gnome.org/GNOME/console/-/commit/0e29a417d52e27da62f5cac461400be6a764dc65.patch";
       sha256 = "sha256-5ORNZOxjC5dMk9VKaBcJu5OV1SEZo9SNUbN4Ob5hVJs=";
     })
+
+    # Fix Nautilus extension in 43.
+    # https://gitlab.gnome.org/GNOME/console/-/merge_requests/104
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/console/-/commit/e0131faeabdce95bfe1ea260b1ed439120abf1db.patch";
+      sha256 = "56lw/lTshVVda31ohcS8j38JL4UwyvtmSLEYkUMYylY=";
+    })
   ];
 
   buildInputs = [
