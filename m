From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.poetry-dynamic-versioning: fix build after last version bump
Date: Mon, 16 Jan 2023 22:38:55 +0000
Message-ID: <211155.patch.641d2d410a2a@nixpkgs.nixlore.dev>
In-Reply-To: <211155@nixpkgs.nixlore.dev>
References: <211155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211155/commits/641d2d410a2a4c682315390167a512532160f68d
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/poetry-dynamic-versioning/default.nix        | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix b/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix
index e42228eb3b4e..88a20c7d0315 100644
--- a/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix
+++ b/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix
@@ -43,6 +43,8 @@ buildPythonPackage rec {
     # these require .git, but leaveDotGit = true doesn't help
     "test__get_version__defaults"
     "test__get_version__format_jinja"
+    # these expect to be able to run the poetry cli which fails in test hook
+    "test_integration"
   ];
 
   pythonImportsCheck = [
