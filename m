From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] longDescription: add configuration.nix snippet
Date: Mon, 29 Mar 2021 17:04:07 +0000
Message-ID: <117955.patch.27d7c23d8df8@nixpkgs.nixlore.dev>
In-Reply-To: <117955@nixpkgs.nixlore.dev>
References: <117955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117955/commits/27d7c23d8df86ba9d48ac3df0d4d5d94481269c6
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/nullfs/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/filesystems/nullfs/default.nix b/pkgs/tools/filesystems/nullfs/default.nix
index d8da2d546e08..17c4fa12d055 100644
--- a/pkgs/tools/filesystems/nullfs/default.nix
+++ b/pkgs/tools/filesystems/nullfs/default.nix
@@ -40,6 +40,11 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Virtual black hole file system that behaves like /dev/null";
     longDescription = ''
+      configuration.nix:
+      {
+        boot.extraModulePackages = [ pkgs.nullfs ];
+      }
+
       usage:
       modprobe nullfs
       mkdir /tmp/nullfs
