From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] mat2: Document that upstream signs their release artefacts
Date: Mon, 08 Feb 2021 17:10:57 +0000
Message-ID: <112413.patch.9bdb3a7bebff@nixpkgs.nixlore.dev>
In-Reply-To: <112413@nixpkgs.nixlore.dev>
References: <112413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112413/commits/9bdb3a7bebff2f78a00e4fe3b11655a6b5da37db
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mat2/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/mat2/default.nix b/pkgs/tools/misc/mat2/default.nix
index bc00711a0ea1..bdd69f74106e 100644
--- a/pkgs/tools/misc/mat2/default.nix
+++ b/pkgs/tools/misc/mat2/default.nix
@@ -4,6 +4,9 @@ python3Packages.buildPythonPackage rec {
 	pname = "mat2";
 	version = "0.12.0";
 
+	# TODO: Verify upstream's signature, to ensure maintainers get an authentic
+	#  archive when importing a new version and setting its hash.
+	# #43233 mentions adding support in Nix's tooling, but nothing seems to exist.
 	srcs = fetchurl {
 		url = "${meta.homepage}/-/archive/${version}/${pname}-${version}.tar.gz";
 		sha256 = "185shmq35y2qj8ydy9l6v53flv536b8hrmv35b6ly22bczfs99yj";
