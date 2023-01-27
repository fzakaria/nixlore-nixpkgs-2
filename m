From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] colima: add comment on why we use lima-bin on darwin
Date: Fri, 27 Jan 2023 16:18:44 +0000
Message-ID: <212980.patch.e75161f4ba59@nixpkgs.nixlore.dev>
In-Reply-To: <212980@nixpkgs.nixlore.dev>
References: <212980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212980/commits/e75161f4ba591199af1a7bd8fac3d77115b267a1
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/colima/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index 0e0f97562a21..4654b4b56ab4 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -11,6 +11,8 @@
 , colima
 }:
 
+# use lima-bin on darwin to support native macOS virtualization
+# https://github.com/NixOS/nixpkgs/pull/209171
 let lima-drv = if stdenv.isDarwin then lima-bin else lima;
 in
 buildGoModule rec {
