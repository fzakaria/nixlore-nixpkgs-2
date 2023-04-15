From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbd: split headers to "dev" output
Date: Sat, 15 Apr 2023 09:57:48 +0000
Message-ID: <226247.patch.8604beb4191e@nixpkgs.nixlore.dev>
In-Reply-To: <226247@nixpkgs.nixlore.dev>
References: <226247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226247/commits/8604beb4191e31120bb9a4099703995815f9d83d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally installation of keyboard tools should not pull in headers
of pkg-config development files. It's not a big change in closure size
for thins specific package but changes like this do add up.
---
 pkgs/os-specific/linux/kbd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kbd/default.nix b/pkgs/os-specific/linux/kbd/default.nix
index c58a1b8db07e..f4290352c93d 100644
--- a/pkgs/os-specific/linux/kbd/default.nix
+++ b/pkgs/os-specific/linux/kbd/default.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-zN9FI4emOAlz0pJzY+nLuTn6IGiRWm+Tf/nSRSICRoM=";
   };
 
+  outputs = [ "out" "dev" ];
+
   configureFlags = [
     "--enable-optional-progs"
     "--enable-libkeymap"
