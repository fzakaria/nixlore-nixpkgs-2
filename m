From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: remove unused build input
Date: Sun, 23 Oct 2022 09:20:02 +0000
Message-ID: <197345.patch.5b7d3d28ca4c@nixpkgs.nixlore.dev>
In-Reply-To: <197345@nixpkgs.nixlore.dev>
References: <197345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197345/commits/5b7d3d28ca4c5cf991e36a870ea4a3be3ee2a491
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package `libmysqlclient` is required for MySQL support.

Because it is not a Python package, adding it to
`propagatedBuildInputs` has no effects on the build output.

It could be added to `path` instead, but because we're only
supporting and testing postgresql suppport in NixOS,
we should leave it out.
---
 pkgs/applications/office/paperless-ngx/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
index 6fa29c1dbbd7..e11b34e52bcf 100644
--- a/pkgs/applications/office/paperless-ngx/default.nix
+++ b/pkgs/applications/office/paperless-ngx/default.nix
@@ -115,7 +115,6 @@ python.pkgs.pythonPackages.buildPythonApplication rec {
     inotifyrecursive
     joblib
     langdetect
-    pkgs.libmysqlclient
     lxml
     msgpack
     numpy
