From: "peelz" <LouisTakePILLz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdeApplications: split drv name into pname and version attributes
Date: Mon, 14 Dec 2020 19:44:26 +0000
Message-ID: <106923.patch.d074587a8d48@nixpkgs.nixlore.dev>
In-Reply-To: <106923@nixpkgs.nixlore.dev>
References: <106923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106923/commits/d074587a8d4882c8983cf71cf6262603c5f1070b
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change aims to make it easier to access the package name and
version individually when writing overlays for KDE derivations.
---
 pkgs/applications/kde/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 315a5b358855..1f0f7b5ace3f 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -42,8 +42,8 @@ let
         libsForQt5.callPackage ({ mkDerivation }: mkDerivation) {};
     in
       mkDerivation (args // {
-        name = "${name}-${version}";
-        inherit src;
+        pname = name;
+        inherit src version;
 
         outputs = args.outputs or [ "out" ];
 
