From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rke2_1_34: drop
Date: Sun, 13 Dec 2026 16:25:52 +0000
Message-ID: <601916.patch.63ed5a2ad0f9@nixpkgs.nixlore.dev>
In-Reply-To: <601916@nixpkgs.nixlore.dev>
References: <601916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601916/commits/63ed5a2ad0f9f91eb1ae70341c80f011256f2b5e
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EOL: https://kubernetes.io/releases/1.34/
---
 pkgs/applications/networking/cluster/rke2/default.nix | 2 --
 pkgs/top-level/aliases.nix                            | 1 +
 pkgs/top-level/all-packages.nix                       | 1 -
 3 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index b6a2ade730d9..f3cd108e6da5 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -5,8 +5,6 @@ let
   extraArgs = removeAttrs args [ "callPackage" ];
 in
 rec {
-  rke2_1_34 = common (import ./1_34/versions.nix) extraArgs;
-
   rke2_1_35 = common (import ./1_35/versions.nix) extraArgs;
 
   rke2_1_36 = common (import ./1_36/versions.nix) extraArgs;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8e0ae5788ceb..ddea923866d3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2513,6 +2513,7 @@ mapAliases {
   rke2_1_31 = throw "'rke2_1_31' has been removed from nixpkgs as it has reached end of life"; # Added 2025-12-08
   rke2_1_32 = throw "'rke2_1_32' has been removed from nixpkgs as it has reached end of life"; # Added 2026-04-04
   rke2_1_33 = throw "'rke2_1_33' has been removed from nixpkgs as it has reached end of life"; # Added 2026-09-02
+  rke2_1_34 = throw "'rke2_1_34' has been removed from nixpkgs as it has reached end of life"; # Added 2026-12-13
   rl_json = throw "'rl_json' has been renamed to/replaced by 'tclPackages.rl_json'"; # Converted to throw 2025-10-27
   rmfuse = throw "'rmfuse' has been removed from nixpkgs because it's not working with the upstream service anymore"; # Added 2026-11-08
   rnsapi = throw "'rnsapi' has been removed as it is unmaintained upstream."; # Added 2026-11-21
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb4b7313dd98..71f3b9339ca1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8280,7 +8280,6 @@ with pkgs;
   ringboard-wayland = callPackage ../by-name/ri/ringboard/package.nix { displayServer = "wayland"; };
 
   inherit (callPackage ../applications/networking/cluster/rke2 { })
-    rke2_1_34
     rke2_1_35
     rke2_1_36
     rke2_1_37
