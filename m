From: "Josh Moller-Mara" <jmm@cns.nyu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.system-monitor: fix system-monitor name collision
Date: Fri, 30 Jul 2021 21:34:41 +0000
Message-ID: <132170.patch.5806a57ce637@nixpkgs.nixlore.dev>
In-Reply-To: <132170@nixpkgs.nixlore.dev>
References: <132170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132170/commits/5806a57ce637a9002e22454dfa4769d14385a706
X-GitHub-Login: mm--
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"system-monitor@paradoxxx.zero.gmail.com" is manually packaged,
"System_Monitor@bghome.gmail.com" is automatically packaged.
Both have the extensionPortalSlug "system-monitor", but the former
gets shadowed by the latter.
---
 pkgs/desktops/gnome/extensions/extensionRenames.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
index 9df97998891f..674720b4eeb2 100644
--- a/pkgs/desktops/gnome/extensions/extensionRenames.nix
+++ b/pkgs/desktops/gnome/extensions/extensionRenames.nix
@@ -13,6 +13,8 @@
   "lockkeys@vaina.lt" = "lock-keys";
   "lockkeys@fawtytoo" = "lock-keys-2";
 
+  "system-monitor@paradoxxx.zero.gmail.com" = "system-monitor"; # manually packaged
+  "System_Monitor@bghome.gmail.com" = "system-monitor-2";
 
 
   # ############################################################################
