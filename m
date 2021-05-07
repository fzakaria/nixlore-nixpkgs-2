From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/check-hydra-by-maintainer: use `pkgs.hydra-check` from package set itself
Date: Fri, 07 May 2021 17:39:50 +0000
Message-ID: <122060.patch.acb7b55d925c@nixpkgs.nixlore.dev>
In-Reply-To: <122060@nixpkgs.nixlore.dev>
References: <122060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122060/commits/acb7b55d925c81648674eab9efe5fb55548fe6b3
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/check-hydra-by-maintainer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/check-hydra-by-maintainer.nix b/maintainers/scripts/check-hydra-by-maintainer.nix
index cecf65ec66dc..326aae47f8c5 100644
--- a/maintainers/scripts/check-hydra-by-maintainer.nix
+++ b/maintainers/scripts/check-hydra-by-maintainer.nix
@@ -48,6 +48,7 @@ let
 in
 pkgs.stdenv.mkDerivation {
   name = "nixpkgs-update-script";
+  buildInputs = [ pkgs.hydra-check ];
   buildCommand = ''
     echo ""
     echo "----------------------------------------------------------------"
