From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3.pkgs.awkward-cpp: work around scikit-build-core build dependency issue
Date: Tue, 01 Aug 2023 09:33:25 +0000
Message-ID: <246529.patch.8c21371942aa@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/8c21371942aa8e73be62729bda944707922e72ef
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/awkward-cpp/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/awkward-cpp/default.nix b/pkgs/development/python-modules/awkward-cpp/default.nix
index c64d29d03990..4e962bafd27c 100644
--- a/pkgs/development/python-modules/awkward-cpp/default.nix
+++ b/pkgs/development/python-modules/awkward-cpp/default.nix
@@ -21,6 +21,16 @@ buildPythonPackage rec {
     hash = "sha256-gTO7rxgkjdUgSkF6Ztq5bhti5VUpsrhocOLz7L6xllE=";
   };
 
+  # scikit-build-core includes ninja as a required dependency during build-time
+  # dependency validation in its get_requires_for_build_wheel method, but it
+  # seems to default to whatever CMake's default generator is, which for our
+  # CMake is "Unix Makefiles".
+  #
+  # Setting this environment variable will tell scikit-build-core that we are
+  # not using ninja even when it computes its required build dependencies.
+  #
+  env.CMAKE_GENERATOR = "Unix Makefiles";
+
   nativeBuildInputs = [
     cmake
     pybind11
