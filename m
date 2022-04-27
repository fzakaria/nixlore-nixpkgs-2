From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matplotlib: omit tkinter if broken
Date: Wed, 27 Apr 2022 04:13:36 +0000
Message-ID: <170565.patch.ad35e9bd4cfc@nixpkgs.nixlore.dev>
In-Reply-To: <170565@nixpkgs.nixlore.dev>
References: <170565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170565/commits/ad35e9bd4cfcf66a0cc15329b28c03f11d33cff6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matplotlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index cc118d9f0ab0..42ee336e9cc6 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -5,7 +5,7 @@
 , enableGhostscript ? true, ghostscript, gtk3
 , enableGtk3 ? false, cairo
 # darwin has its own "MacOSX" backend
-, enableTk ? !stdenv.isDarwin, tcl, tk, tkinter
+, enableTk ? !stdenv.isDarwin && !tkinter.meta.broken, tcl, tk, tkinter
 , enableQt ? false, pyqt5
 # required for headless detection
 , libX11, wayland
