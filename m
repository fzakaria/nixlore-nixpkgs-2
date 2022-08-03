From: "Ivan Jager" <aij+git@mrph.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patdiff: Restore top-level pkgs attribute
Date: Wed, 03 Aug 2022 12:02:14 +0000
Message-ID: <185003.patch.1c87106da43d@nixpkgs.nixlore.dev>
In-Reply-To: <185003@nixpkgs.nixlore.dev>
References: <185003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185003/commits/1c87106da43daf221c80a085d9482faf206cac5a
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid breaking configurations that used it before it was
moved to ocamlPackages in 242001d836b2ba07b013f4db683004c99151c501
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1d0f8861df1..10f16a8704cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4372,6 +4372,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  inherit (ocamlPackages) patdiff;
+
   patool = with python3Packages; toPythonApplication patool;
 
   pbgopy = callPackage ../tools/text/pbgopy { };
