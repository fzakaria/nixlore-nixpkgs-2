From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/89] persistenced: fix eval
Date: Mon, 11 Jan 2021 08:20:06 +0000
Message-ID: <109007.patch.4f0da4558fc1@nixpkgs.nixlore.dev>
In-Reply-To: <109007@nixpkgs.nixlore.dev>
References: <109007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109007/commits/4f0da4558fc1e145bef49ab042f6eacdb4d4eb8f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken by https://github.com/NixOS/nixpkgs/pull/108978
---
 pkgs/os-specific/linux/nvidia-x11/persistenced.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
index 193aa548021d..9a3daa3d2705 100644
--- a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
@@ -1,6 +1,7 @@
 nvidia_x11: sha256:
 
 { stdenv
+, lib
 , fetchFromGitHub
 , m4
 , libtirpc
