From: "Phil Dyer" <phildyer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] r-documentation: discuss hydra builds
Date: Mon, 11 Oct 2021 05:11:40 +0000
Message-ID: <141229.patch.e8d9847ec7ed@nixpkgs.nixlore.dev>
In-Reply-To: <141229@nixpkgs.nixlore.dev>
References: <141229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141229/commits/e8d9847ec7ed28c3eb7e8000e061e96ca8021e6b
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/r.section.md | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
index ad0fb10987c9..8494d69f56e7 100644
--- a/doc/languages-frameworks/r.section.md
+++ b/doc/languages-frameworks/r.section.md
@@ -125,3 +125,12 @@ patches and special requirements. These overrides are specified in the
 `pkgs/development/r-modules/default.nix` file. As the `*-packages.nix`
 contents are automatically generated it should not be edited and broken
 builds should be addressed using overrides.
+
+## Fixing packages {#fixing-packages}
+
+Hydra will attempt to build all the R packages in the branch
+`nixpkgs/r-updates`, and the results can be found at
+https://hydra.nixos.org/jobset/nixpkgs/r-updates
+
+Once the package set has been updated, push to `nixpkgs/r-updates`
+and fix any packages that are broken before submitting a PR to `master`.
