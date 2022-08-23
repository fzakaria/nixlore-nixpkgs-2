From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xyce: fix eval after #187842
Date: Tue, 23 Aug 2022 06:44:24 +0000
Message-ID: <187969.patch.05aa6c10269b@nixpkgs.nixlore.dev>
In-Reply-To: <187969@nixpkgs.nixlore.dev>
References: <187969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187969/commits/05aa6c10269bf4e988e9f69c3633d69247311747
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/xyce/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
index 40c6408b666b..529dffc70b15 100644
--- a/pkgs/applications/science/electronics/xyce/default.nix
+++ b/pkgs/applications/science/electronics/xyce/default.nix
@@ -118,7 +118,6 @@ stdenv.mkDerivation rec {
   checkInputs = [
     bc
     perl
-    perlPackages.DigestMD5
     (python3.withPackages (ps: with ps; [ numpy scipy ]))
   ] ++ lib.optionals withMPI [ mpi openssh ];
 
