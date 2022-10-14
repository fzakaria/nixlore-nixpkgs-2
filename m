From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] pipewire: import upstream-recommended crash fix patch
Date: Fri, 14 Oct 2022 17:04:24 +0000
Message-ID: <196019.patch.3d36cae07f2d@nixpkgs.nixlore.dev>
In-Reply-To: <196019@nixpkgs.nixlore.dev>
References: <196019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196019/commits/3d36cae07f2d36694d5eb7d0f674f2965a729af5
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 414558010282f8ba85b39362ae7185936033be4e)
Signed-off-by: Domen Kožar <domen@dev.si>
(cherry picked from commit 8a142a1d8828e5d42f7f37f3c79a4cc169572866)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/development/libraries/pipewire/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 38c8dfef0cbf..f264618f3135 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -2,6 +2,7 @@
 , lib
 , buildPackages
 , fetchFromGitLab
+, fetchpatch
 , removeReferencesTo
 , python3
 , meson
@@ -103,6 +104,13 @@ let
       ./0090-pipewire-config-template-paths.patch
       # Place SPA data files in lib output to avoid dependency cycles
       ./0095-spa-data-dir.patch
+
+      # FIXME: fix JACK crash with Ardour6, recommended by upstream, remove in .55
+      (fetchpatch {
+        name = "fix-jack-crash";
+        url = "https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/40552a0e914c3aef48ce59ce1bfb9d80516aa893.patch";
+        sha256 = "sha256-ifVVBoloq1ILgKDPSjjpaw0kbzl+Ok6PZcjG3rsfRuU=";
+      })
     ];
 
     nativeBuildInputs = [
