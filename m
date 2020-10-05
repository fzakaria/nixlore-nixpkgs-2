From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-compliance: fix build
Date: Mon, 05 Oct 2020 18:09:00 +0000
Message-ID: <99643.patch.259f7224378a@nixpkgs.nixlore.dev>
In-Reply-To: <99643@nixpkgs.nixlore.dev>
References: <99643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99643/commits/259f7224378a2ed588d769027ead2e6b398c990b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Disables lock of pythonPackages.ipython to allow
    building with what's in nixpkgs

(cherry picked from commit 85ce3805647d12397969d87504493158d726ad1f)
---
 .../networking/cluster/terraform-compliance/default.nix      | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-compliance/default.nix b/pkgs/applications/networking/cluster/terraform-compliance/default.nix
index e906f035fda2..6205b3bf5fe5 100644
--- a/pkgs/applications/networking/cluster/terraform-compliance/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-compliance/default.nix
@@ -27,6 +27,11 @@ buildPythonApplication rec {
     sha256 = "161mszmxqp3wypnda48ama2mmq8yjilkxahwc1mxjwzy1n19sn7v";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "IPython==7.16.1" "IPython"
+  '';
+
   checkInputs = [ pytestCheckHook ];
 
   disabledTests = [
