From: "wyndon" <git_pzpbjt5v@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsMusl.openssh: fix build
Date: Fri, 22 Apr 2022 13:51:46 +0000
Message-ID: <169795.patch.3d558abf6b5a@nixpkgs.nixlore.dev>
In-Reply-To: <169795@nixpkgs.nixlore.dev>
References: <169795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169795/commits/3d558abf6b5a2b08b167a85a916818bb6fc2c600
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index bd127b9092cc..4245d06a1cd0 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -37,6 +37,11 @@ stdenv.mkDerivation rec {
   patches = [
     ./locale_archive.patch
 
+    (fetchurl {
+      url = "https://git.alpinelinux.org/aports/plain/main/openssh/gss-serv.c.patch?id=a7509603971ce2f3282486a43bb773b1b522af83";
+      sha256 = "sha256-eFFOd4B2nccRZAQWwdBPBoKWjfEdKEVGJvKZAzLu3HU=";
+    })
+
     # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
     ./dont_create_privsep_path.patch
   ] ++ extraPatches;
