From: "Andrew Hamon" <and.ham95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watchman: add version to binary
Date: Mon, 20 Mar 2023 17:58:52 +0000
Message-ID: <222231.patch.2af44e355256@nixpkgs.nixlore.dev>
In-Reply-To: <222231@nixpkgs.nixlore.dev>
References: <222231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222231/commits/2af44e355256e7a9d7377acfd4aeb3153dbffd81
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/watchman/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/watchman/default.nix b/pkgs/development/tools/watchman/default.nix
index 7a042ac8bc73..c68683dbecb0 100644
--- a/pkgs/development/tools/watchman/default.nix
+++ b/pkgs/development/tools/watchman/default.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation rec {
     "-DBUILD_SHARED_LIBS=ON"
     "-DENABLE_EDEN_SUPPORT=NO" # requires sapling (formerly known as eden), which is not packaged in nixpkgs
     "-DWATCHMAN_STATE_DIR=${stateDir}"
+    "-DWATCHMAN_VERSION_OVERRIDE=${version}"
   ] ++ lib.optionals stdenv.isDarwin [
     "-DCMAKE_OSX_DEPLOYMENT_TARGET=10.14" # For aligned allocation
   ];
