From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awscli2: 2.5.6 -> 2.7.3
Date: Fri, 17 Jun 2022 00:18:53 +0000
Message-ID: <177949.patch.9fcfafaef4c4@nixpkgs.nixlore.dev>
In-Reply-To: <177949@nixpkgs.nixlore.dev>
References: <177949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177949/commits/9fcfafaef4c424a5ccf067cec0257fcb8c836997
X-GitHub-Login: colin-arnott-xero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- upgrade package

- test overrides

- add myself as maintainer

(cherry picked from commit 43e661da405cb916977c4a91bd6567ba6f1bb641)

This change backports an awscli2 upgrade required by helm/helm#10975. At
some point helm was upgraded and client.authentication.k8s.io/v1alpha1
support was dropped. This does not appear to affect kubectl, as that
tool appears to function with either apiVersion.
---
 pkgs/tools/admin/awscli2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
index 061981672d95..ca74704309d3 100644
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -29,13 +29,13 @@ let
 in
 with py.pkgs; buildPythonApplication rec {
   pname = "awscli2";
-  version = "2.5.6"; # N.B: if you change this, check if overrides are still up-to-date
+  version = "2.7.3"; # N.B: if you change this, check if overrides are still up-to-date
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-cli";
     rev = version;
-    sha256 = "sha256-NANdm2RK4U5sXPuGbC8KUGXsbYl/WwAoUep4JxJA5lI=";
+    sha256 = "sha256-CM20zBuby1X+XOiphDDtWHUB08Mw7IYf0aZUWIvEAqI=";
   };
 
   propagatedBuildInputs = [
@@ -100,6 +100,6 @@ with py.pkgs; buildPythonApplication rec {
     changelog = "https://github.com/aws/aws-cli/blob/${version}/CHANGELOG.rst";
     description = "Unified tool to manage your AWS services";
     license = licenses.asl20;
-    maintainers = with maintainers; [ bhipple davegallant ];
+    maintainers = with maintainers; [ bhipple davegallant bryanasdev000 ];
   };
 }
