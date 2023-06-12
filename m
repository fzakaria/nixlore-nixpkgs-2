From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-migrate: fix build on darwin
Date: Mon, 12 Jun 2023 22:21:06 +0000
Message-ID: <237440.patch.a0f3dede94b6@nixpkgs.nixlore.dev>
In-Reply-To: <237440@nixpkgs.nixlore.dev>
References: <237440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237440/commits/a0f3dede94b69ea049a711e76a5a52aec920a805
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-migrate/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/go-migrate/default.nix b/pkgs/development/tools/go-migrate/default.nix
index 4df1993eb081..45ee3203b03d 100644
--- a/pkgs/development/tools/go-migrate/default.nix
+++ b/pkgs/development/tools/go-migrate/default.nix
@@ -11,7 +11,8 @@ buildGoModule rec {
     sha256 = "sha256-XpZX8a/ITFyqz5TabzjHgz4iWjP09Q7Fuy5EpYp4sKs=";
   };
 
-  vendorHash = "sha256-dOd5aYV7h5Bma32btEa0UpA3dnIIhwM/rl7hWrPvgMM=";
+  proxyVendor = true; # darwin/linux hash mismatch
+  vendorHash = "sha256-I3gOVUhzaV5gbUtrS8SwZBA9xtR/rbLwTp/56Zll3+Q=";
 
   subPackages = [ "cmd/migrate" ];
 
