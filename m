From: "Oliver Davies" <oliver@oliverdavies.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openapi-generate-html: init at 0.5.4
Date: Sat, 11 Apr 2026 20:52:46 +0000
Message-ID: <509082.patch.2a2628af71c0@nixpkgs.nixlore.dev>
In-Reply-To: <509082@nixpkgs.nixlore.dev>
References: <509082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509082/commits/2a2628af71c0f2ebb9e7c4175701403c29d50a45
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openapi-generate-html/package.nix      | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/op/openapi-generate-html/package.nix

diff --git a/pkgs/by-name/op/openapi-generate-html/package.nix b/pkgs/by-name/op/openapi-generate-html/package.nix
new file mode 100644
index 000000000000..6239c1744665
--- /dev/null
+++ b/pkgs/by-name/op/openapi-generate-html/package.nix
@@ -0,0 +1,19 @@
+{ buildNpmPackage, fetchFromGitHub }:
+
+buildNpmPackage rec {
+  pname = "openapi-generate-html";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "qazsato";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-lkNgmF1gwtskoCU6wj9yeoz2kEwGSE+nvX+irGNTIAQ=";
+  };
+
+  dontNpmBuild = true;
+
+  npmDepsHash = "sha256-HhGTbaH6O2oBoiYWAK4xX8OzPPdoFWPjiXB3qDu6QsQ=";
+
+  __structuredAttrs = true;
+}
