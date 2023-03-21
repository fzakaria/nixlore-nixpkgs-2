From: "Dylan M. Taylor" <dylan@dylanmtaylor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Tue, 21 Mar 2023 16:08:35 +0000
Message-ID: <222376.patch.c144d6b583ae@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376/commits/c144d6b583aec7fc606945594480ced9f1438f2b
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/default.nix     | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index b21367292c96..201fcac5ebf0 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -80,11 +80,8 @@ let
       checkly = automated-providers.checkly.override { spdx = "MIT"; };
       gitlab = automated-providers.gitlab.override { mkProviderFetcher = fetchFromGitLab; owner = "gitlab-org"; };
       # mkisofs needed to create ISOs holding cloud-init data and wrapped to terraform via deecb4c1aab780047d79978c636eeb879dd68630
-      # Scalr is a very special case because it is not hosted on terraform.io. They do have the source on GitHub however.
-      scalr = automated-providers.scalr.override {
-        homepage = "https://registry.scalr.io/scalr/scalr";
-        mkProviderFetcher = fetchFromGitHub;
-      };
+      # Scalr is a special case because it is not hosted on terraform.io. They do have the source on GitHub however.
+      scalr = automated-providers.scalr.override { mkProviderFetcher = fetchFromGitHub; };
       libvirt = automated-providers.libvirt.overrideAttrs (_: { propagatedBuildInputs = [ cdrtools ]; });
     };
 
