From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bandit: Introduce top-level attribute
Date: Sun, 30 Apr 2023 21:43:03 +0000
Message-ID: <229188.patch.52cb45e6099d@nixpkgs.nixlore.dev>
In-Reply-To: <229188@nixpkgs.nixlore.dev>
References: <229188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229188/commits/52cb45e6099d7dea5e5baa676698bee082364af1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1f25ab32773..fe499cceff89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17555,6 +17555,8 @@ with pkgs;
 
   bam = callPackage ../development/tools/build-managers/bam { };
 
+  bandit = with python3Packages; toPythonApplication bandit;
+
   bazel = bazel_6;
 
   bazel_4 = callPackage ../development/tools/build-managers/bazel/bazel_4 {
