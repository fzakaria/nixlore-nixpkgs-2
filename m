From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.python-lsp-server: unlock pylint
Date: Sat, 09 Oct 2021 13:52:40 +0000
Message-ID: <141107.patch.b23cd3c391d8@nixpkgs.nixlore.dev>
In-Reply-To: <141107@nixpkgs.nixlore.dev>
References: <141107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141107/commits/b23cd3c391d88b5b73a5961f7c3813220e71ba29
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-lsp-server/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/python-lsp-server/default.nix b/pkgs/development/python-modules/python-lsp-server/default.nix
index 9e44a6b151d2..cb6ee7975151 100644
--- a/pkgs/development/python-modules/python-lsp-server/default.nix
+++ b/pkgs/development/python-modules/python-lsp-server/default.nix
@@ -49,6 +49,9 @@ buildPythonPackage rec {
     substituteInPlace setup.cfg \
       --replace "--cov-report html --cov-report term --junitxml=pytest.xml" "" \
       --replace "--cov pylsp --cov test" ""
+
+    substituteInPlace setup.py \
+      --replace "pylint>=2.5.0,<2.10.0" "pylint"
   '';
 
   propagatedBuildInputs = [
