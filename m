From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] ammonite: factor out fetchArtifact.nix
Date: Mon, 22 Feb 2021 01:08:32 +0000
Message-ID: <113967.patch.12db006059fc@nixpkgs.nixlore.dev>
In-Reply-To: <113967@nixpkgs.nixlore.dev>
References: <113967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113967/commits/12db006059fc678356b337bde1b778cd37a5eaf4
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ammonite/fetchArtifact.nix           | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/development/tools/ammonite/fetchArtifact.nix

diff --git a/pkgs/development/tools/ammonite/fetchArtifact.nix b/pkgs/development/tools/ammonite/fetchArtifact.nix
new file mode 100644
index 000000000000..e8a18b248d62
--- /dev/null
+++ b/pkgs/development/tools/ammonite/fetchArtifact.nix
@@ -0,0 +1,18 @@
+{ lib, fetchurl }:
+
+# fetchurl enriched with artifact info in passthru parsed out of the url
+{ sha1, url }:
+
+fetchurl {
+  inherit sha1 url;
+  passthru = let
+               m = builtins.match ''(mirror://maven|https://scala-ci.typesafe.com/artifactory/scala-integration)/(.+)/([a-zA-Z0-9._-]+)/([a-zA-Z0-9._-]+)/[a-zA-Z0-9._-]+\.jar'' url;
+             in
+               if m == null then throw "error parsing artifact url ${url}" else
+               rec {
+                 groupId = lib.replaceStrings ["/"] ["."] (lib.elemAt m 1);
+                 artifactId = lib.elemAt m 2;
+                 version = lib.elemAt m 3;
+                 spec = "${groupId}:${artifactId}:${version}";
+               };
+}
