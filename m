From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.pytorch: .dev->lib.getDev
Date: Fri, 15 Apr 2022 03:02:54 +0000
Message-ID: <168745.patch.917a8bc0edba@nixpkgs.nixlore.dev>
In-Reply-To: <168745@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745/commits/917a8bc0edbab7fc3c1f882374d49c3750dfeffc
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ensures stability in case outputs are removed later
---
 pkgs/development/python-modules/pytorch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
index b0c213f10d7c..db5557c4c678 100644
--- a/pkgs/development/python-modules/pytorch/default.nix
+++ b/pkgs/development/python-modules/pytorch/default.nix
@@ -74,8 +74,8 @@ let
       libcusolver
       libcusparse
       libcurand
-      nccl.dev
-      nccl.out
+      (lib.getDev nccl)
+      nccl
     ];
 
     # ld is going to look for static archives (e.g. libcudart_static.a) in lib64
