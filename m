From: "Oliver Davies" <oliver@oliverdavies.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openapi-generate-html: init at 0.5.4
Date: Sat, 11 Apr 2026 20:52:46 +0000
Message-ID: <509082.patch.cd76337f409c@nixpkgs.nixlore.dev>
In-Reply-To: <509082@nixpkgs.nixlore.dev>
References: <509082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509082/commits/cd76337f409cfee8b791911947929ecd99eaca0c
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openapi-generate-html/package.nix        | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/op/openapi-generate-html/package.nix

diff --git a/pkgs/by-name/op/openapi-generate-html/package.nix b/pkgs/by-name/op/openapi-generate-html/package.nix
new file mode 100644
index 000000000000..bb3b9877cb7d
--- /dev/null
+++ b/pkgs/by-name/op/openapi-generate-html/package.nix
@@ -0,0 +1,17 @@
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
+}
