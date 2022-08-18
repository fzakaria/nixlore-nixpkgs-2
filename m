From: "pinn3" <iam@lacking.education>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgit: Remove comment regarding path needing to be a string
Date: Thu, 18 Aug 2022 02:56:54 +0000
Message-ID: <187210.patch.bab4cdd43a24@nixpkgs.nixlore.dev>
In-Reply-To: <187210@nixpkgs.nixlore.dev>
References: <187210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187210/commits/bab4cdd43a2497dd0fa6303b7f9cc00380e1c185
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was changed in 2019 to be of the actual path type, and has apparently
been working since then.

Closes #143846
---
 pkgs/build-support/fetchgit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index f516c3d5a03b..34a7a330c045 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -65,7 +65,7 @@ else
 stdenvNoCC.mkDerivation {
   inherit name;
   builder = ./builder.sh;
-  fetcher = ./nix-prefetch-git;  # This must be a string to ensure it's called with bash.
+  fetcher = ./nix-prefetch-git;
 
   nativeBuildInputs = [ git ]
     ++ lib.optionals fetchLFS [ git-lfs ];
