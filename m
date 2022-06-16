From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@affinitic.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] terraform-providers: allow go version override in mkProvider (#175943)
Date: Thu, 16 Jun 2022 18:12:45 +0000
Message-ID: <177910.patch.76015a34b8ba@nixpkgs.nixlore.dev>
In-Reply-To: <177910@nixpkgs.nixlore.dev>
References: <177910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177910/commits/76015a34b8ba0edadff0e0abfc135b140ce3d594
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Providers sometimes require other go version than the default go version
coming with `buildGoModule`.

(cherry picked from commit d20c2ae15fccf0eb6807773010f68f0ec8798317)
---
 .../networking/cluster/terraform-providers/default.nix         | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index d5f51f22fae2..f2624c28d1f0 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -19,10 +19,11 @@ let
      , vendorSha256 ? throw "vendorSha256 missing: please use `buildGoModule`" /* added 2022/01 */
      , deleteVendor ? false
      , proxyVendor ? false
+     , mkProviderGoModule ? buildGoModule
      , # Looks like "registry.terraform.io/vancluever/acme"
        provider-source-address
      }@attrs:
-      buildGoModule {
+      mkProviderGoModule {
         pname = repo;
         inherit vendorSha256 version deleteVendor proxyVendor;
         subPackages = [ "." ];
