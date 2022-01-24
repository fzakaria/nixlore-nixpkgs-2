From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] mpc-cli: temporary alias to mpc_cli
Date: Mon, 24 Jan 2022 18:11:03 +0000
Message-ID: <156571.patch.52c5f6c6a1f0@nixpkgs.nixlore.dev>
In-Reply-To: <156571@nixpkgs.nixlore.dev>
References: <156571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156571/commits/52c5f6c6a1f0b8ebe45fc9df9f63b7dc01b1aae7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ac4c0c528c3..a2e314d7c6f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27334,7 +27334,8 @@ with pkgs;
 
   mpg321 = callPackage ../applications/audio/mpg321 { };
 
-  mpc_cli = callPackage ../applications/audio/mpc {
+  mpc_cli = mpc-cli; # TODO: move this to aliases.nix
+  mpc-cli = callPackage ../applications/audio/mpc {
     inherit (python3Packages) sphinx;
   };
 
