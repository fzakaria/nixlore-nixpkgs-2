From: "oliverpauffley" <mrpauffley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.protoc-gen-ts: init at 2.9.1
Date: Tue, 19 Sep 2023 19:04:29 +0000
Message-ID: <256170.patch.1d7316e75e74@nixpkgs.nixlore.dev>
In-Reply-To: <256170@nixpkgs.nixlore.dev>
References: <256170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256170/commits/1d7316e75e74f96250eabe4d4cc5842941a6d0f1
X-GitHub-Login: oliverpauffley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the node package protoc-gen-ts. This is a widely used plugin by
the protoc ecosystem to generate typescript messages from protobuf definitions.

Update pkgs/development/node-packages/overrides.nix

Co-authored-by: Alexey Orlenko <alex@aqrln.net>

Update pkgs/development/node-packages/main-programs.nix

Co-authored-by: Alexey Orlenko <alex@aqrln.net>

feat: swap to buildNpmPackage

Revert "nodePackages.protoc-gen-ts: init at 2.9.1"

This reverts commit b83e16bb5f0c37faa6820d142fcfb52aad345880.
---
 maintainers/maintainer-list.nix           |  9 +++++++
 pkgs/by-name/pr/protoc-gen-ts/package.nix | 30 +++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/pr/protoc-gen-ts/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d3f781ccb80f..898bc3d23d89 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13011,6 +13011,15 @@
     githubId = 1237862;
     name = "Ollie Bunting";
   };
+  ollieP = {
+    email = "mrpauffley@gmail.com";
+    github = "oliverpauffley";
+    githubId = 17577623;
+    name = "Oliver Pauffley";
+    keys = [{
+      fingerprint = "898E 9AF3 BA55 8BBD 27CC  EC76 7763 33D2 65A5 4BED";
+    }];
+  };
   oluceps = {
     email = "nixos@oluceps.uk";
     github = "oluceps";
diff --git a/pkgs/by-name/pr/protoc-gen-ts/package.nix b/pkgs/by-name/pr/protoc-gen-ts/package.nix
new file mode 100644
index 000000000000..2c00ebaa3a5f
--- /dev/null
+++ b/pkgs/by-name/pr/protoc-gen-ts/package.nix
@@ -0,0 +1,30 @@
+{ lib, buildNpmPackage, fetchurl }:
+
+buildNpmPackage rec {
+  pname = "protoc-gen-ts";
+  version = "2.9.1";
+
+  packageName = "@protobuf-ts/protoc";
+  src = fetchurl {
+    url =
+      "https://registry.npmjs.org/@protobuf-ts/protoc/-/protoc-${version}.tgz";
+    # this isnt the correct hash
+    sha512 =
+      "/q2iVDwVDijfZlFZnnm3W6ALbybNskNSww88TfYBaJH49PuQMqhcXUPRu28UouJr9sc/Lr5k6t0TB9Nff3UIsA==";
+  };
+  # this isnt the correct hash
+  npmDepsHash = "sha256-diGu53lJi+Fs7pTAQGCXoDtP7YyKZLIN/2Wo+e1Mzc4=";
+
+  env.PUPPETEER_SKIP_DOWNLOAD = true;
+  dontNpmBuild = true;
+
+  meta = {
+    changelog =
+      "https://github.com/timostamm/protobuf-ts/releases/tag/v${version}";
+    description = "Protobuf and RPC for Typescript";
+    homepage = "https://github.com/timostamm/protobuf-ts";
+    license = lib.licenses.asl20;
+    mainProgram = "@protobuf-ts/plugin";
+    maintainers = with lib.maintainers; [ ollieP ];
+  };
+}
