From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] terraform-providers: set doCheck to false
Date: Thu, 30 Dec 2021 08:50:29 +0000
Message-ID: <152652.patch.a08cfe19a175@nixpkgs.nixlore.dev>
In-Reply-To: <152652@nixpkgs.nixlore.dev>
References: <152652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152652/commits/a08cfe19a17560d3e1f060105db008e7c82b7c56
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is usually a no op anyway
---
 .../networking/cluster/terraform-providers/default.nix          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index afcd55a2b54d..e86bd7df9879 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -13,6 +13,7 @@ let
       pname = data.repo;
       version = data.version;
       subPackages = [ "." ];
+      doCheck = false;
       src = fetchFromGitHub {
         inherit (data) owner repo rev sha256;
       };
@@ -31,6 +32,7 @@ let
       version = data.version;
       goPackagePath = "github.com/${data.owner}/${data.repo}";
       subPackages = [ "." ];
+      doCheck = false;
       src = fetchFromGitHub {
         inherit (data) owner repo rev sha256;
       };
