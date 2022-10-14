From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus: Don't use systemd with clang
Date: Fri, 14 Oct 2022 13:46:45 +0000
Message-ID: <195977.patch.604de5265e19@nixpkgs.nixlore.dev>
In-Reply-To: <195977@nixpkgs.nixlore.dev>
References: <195977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195977/commits/604de5265e19990f8b73d1fe9c32cc55e39eac37
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid things that don't build.
---
 pkgs/development/libraries/dbus/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
index 075f2a67b70e..7ff6e3082c78 100644
--- a/pkgs/development/libraries/dbus/default.nix
+++ b/pkgs/development/libraries/dbus/default.nix
@@ -4,7 +4,9 @@
 , fetchurl
 , pkg-config
 , expat
-, enableSystemd ? stdenv.isLinux && !stdenv.hostPlatform.isStatic
+, enableSystemd ? stdenv.isLinux
+    && !stdenv.hostPlatform.isStatic
+    && !stdenv.cc.isClang
 , systemdMinimal
 , audit
 , libapparmor
