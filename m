From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtk_9: Fix build
Date: Sat, 07 May 2022 15:11:35 +0000
Message-ID: <171958.patch.0a58715b9946@nixpkgs.nixlore.dev>
In-Reply-To: <171958@nixpkgs.nixlore.dev>
References: <171958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171958/commits/0a58715b994656c36bbce91e5e7f47ed72e9dbe2
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport patch from 9.1.0 – unfortunately updating breaks vtk_9_withQt5.
---
 pkgs/development/libraries/vtk/9.x.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/vtk/9.x.nix b/pkgs/development/libraries/vtk/9.x.nix
index b95bcb2b8693..5e918e8122fd 100644
--- a/pkgs/development/libraries/vtk/9.x.nix
+++ b/pkgs/development/libraries/vtk/9.x.nix
@@ -2,4 +2,13 @@ import ./generic.nix {
   majorVersion = "9.0";
   minorVersion = "3";
   sourceSha256 = "vD65Ylsrjb/stgUqKrCR/JFAXeQzOw7GjzMjgVFU7Yo=";
+
+  patchesToFetch = [
+    # Add missing header includes.
+    # https://gitlab.kitware.com/vtk/vtk/-/merge_requests/7611
+    {
+     url = "https://gitlab.kitware.com/vtk/vtk/-/commit/e066c3f4fbbfe7470c6207db0fc3f3952db633cb.patch";
+     sha256 = "ggmDisS3qoMquOqrmIYlCIT7TLxP/DUtW29ktjaEnlM=";
+    }
+  ];
 }
