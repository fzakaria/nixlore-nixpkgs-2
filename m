From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] velero: remove old heptio-ark package
Date: Mon, 21 Sep 2020 05:24:16 +0000
Message-ID: <98371.patch.617d5b7fca82@nixpkgs.nixlore.dev>
In-Reply-To: <98371@nixpkgs.nixlore.dev>
References: <98371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98371/commits/617d5b7fca82ee8757decff563e195f149ee8875
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Bryan A. S <bryanasdev000@gmail.com>
---
 .../networking/cluster/heptio-ark/default.nix | 25 -------------------
 1 file changed, 25 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/heptio-ark/default.nix

diff --git a/pkgs/applications/networking/cluster/heptio-ark/default.nix b/pkgs/applications/networking/cluster/heptio-ark/default.nix
deleted file mode 100644
index aa86dcbeb241..000000000000
--- a/pkgs/applications/networking/cluster/heptio-ark/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
-
-buildGoPackage rec {
-  pname = "heptio-ark";
-  version = "0.10.0";
-
-  goPackagePath = "github.com/heptio/ark";
-
-  src = fetchFromGitHub {
-    rev = "v${version}";
-    owner = "heptio";
-    repo = "ark";
-    sha256 = "18h9hvp95va0hyl268gnzciwy1dqmc57bpifbj885870rdfp0ffv";
-  };
-
-  excludedPackages = [ "issue-template-gen" ];
-
-  meta = with stdenv.lib; {
-    description = "A utility for managing disaster recovery, specifically for your Kubernetes cluster resources and persistent volumes";
-    homepage = "https://heptio.github.io/ark/";
-    license = licenses.asl20;
-    maintainers = [maintainers.mbode];
-    platforms = platforms.unix;
-  };
-}
