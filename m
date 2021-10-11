From: "Phil Dyer" <phildyer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] r-documentation: only need fixes for core packages
Date: Mon, 11 Oct 2021 05:11:41 +0000
Message-ID: <141229.patch.9fa06b5e625f@nixpkgs.nixlore.dev>
In-Reply-To: <141229@nixpkgs.nixlore.dev>
References: <141229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141229/commits/9fa06b5e625fe7134a65a24ce42e79318cfb878c
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/r.section.md | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
index 8494d69f56e7..6e7bd0736a7e 100644
--- a/doc/languages-frameworks/r.section.md
+++ b/doc/languages-frameworks/r.section.md
@@ -126,11 +126,18 @@ patches and special requirements. These overrides are specified in the
 contents are automatically generated it should not be edited and broken
 builds should be addressed using overrides.
 
-## Fixing packages {#fixing-packages}
+## Verify that core packages build {#verify-that-core-packages-build}
 
-Hydra will attempt to build all the R packages in the branch
-`nixpkgs/r-updates`, and the results can be found at
-https://hydra.nixos.org/jobset/nixpkgs/r-updates
+Once the package set has been updated, push to `nixpkgs/r-updates`.
 
-Once the package set has been updated, push to `nixpkgs/r-updates`
-and fix any packages that are broken before submitting a PR to `master`.
+Hydra will attempt to build all the R packages in the `nixpkgs` branch
+[r-updates](https://github.com/NixOS/nixpkgs/tree/r-updates), and the results
+can be found at https://hydra.nixos.org/jobset/nixpkgs/r-updates
+
+Check that the core packages used by `generate-r-packages.R` (listed below) are
+building. Fix any core packages that are broken before submitting a PR to
+`master`. Other broken packages can be fixed on demand.
+
+- data.table
+- parallel
+- BiocManager
