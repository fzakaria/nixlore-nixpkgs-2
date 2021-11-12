From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] azure-cli: adjust knack override
Date: Fri, 12 Nov 2021 16:03:50 +0000
Message-ID: <145642.patch.b2923d3517bf@nixpkgs.nixlore.dev>
In-Reply-To: <145642@nixpkgs.nixlore.dev>
References: <145642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145642/commits/b2923d3517bf6e2b0376979e8f770695b78694cd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/azure-cli/python-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
index 8b93e0825f86..6c900bfba8f2 100644
--- a/pkgs/tools/admin/azure-cli/python-packages.nix
+++ b/pkgs/tools/admin/azure-cli/python-packages.nix
@@ -495,6 +495,17 @@ let
           inherit version;
           sha256 = "sha256-TqpQocXnnRxcjl4XBbZhchsLg6CJaV5Z4inMJsZJY7k=";
         };
+        propagatedBuildInputs = [
+          argcomplete
+          colorama
+          jmespath
+          pygments
+          pyyaml
+          tabulate
+        ];
+
+        checkInputs = [ mock vcrpy pytestCheckHook ];
+
       });
 
       sshtunnel = super.sshtunnel.overridePythonAttrs(oldAttrs: rec {
