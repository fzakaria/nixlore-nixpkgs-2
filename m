From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mercurial: add patch fixing a test for aarch64
Date: Mon, 14 Mar 2022 16:02:05 +0000
Message-ID: <164130.patch.d5e4a66b7dfc@nixpkgs.nixlore.dev>
In-Reply-To: <164130@nixpkgs.nixlore.dev>
References: <164130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164130/commits/d5e4a66b7dfc605ea6d743b88f8a7b6965564f0c
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream patch from https://phab.mercurial-scm.org/D12374.
---
 pkgs/applications/version-management/mercurial/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index 9dc3e0329e3c..808974a5f0d4 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -31,6 +31,12 @@ let
     patches = [
       # Fix the type of libc buffer for aarch64-linux
       ./fix-rhg-type-aarch64.patch
+
+      (fetchpatch {
+        name = "revlog-fix-wrong-type-of-rank_unknown-variable.patch";
+        url = "https://phab.mercurial-scm.org/D12374?id=32639&download=true";
+        sha256 = "sha256-5+7FW1ghTqfUKjqzfiTDHZXilYVfhCi7rKfYOnHWoD0=";
+      })
     ];
 
     format = "other";
