From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] litex: init at 2023.04
Date: Wed, 14 Jun 2023 00:32:54 +0000
Message-ID: <237658.patch.b2d52f1d67af@nixpkgs.nixlore.dev>
In-Reply-To: <237658@nixpkgs.nixlore.dev>
References: <237658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237658/commits/b2d52f1d67afc2b1aa4cdb257d4cfe38564544b9
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/litex/default.nix          | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/litex/default.nix

diff --git a/pkgs/development/python-modules/litex/default.nix b/pkgs/development/python-modules/litex/default.nix
new file mode 100644
index 000000000000..231da0226717
--- /dev/null
+++ b/pkgs/development/python-modules/litex/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, migen
+, packaging
+, requests
+, pyserial
+}:
+
+buildPythonPackage rec {
+  pname = "litex";
+  version = "2023.04";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "enjoy-digital";
+    repo = "litex";
+    rev = version;
+    hash = "sha256-XXcYrCyFysglKT8AChyOT8rweG6IChEpueL+SFKc1Aw=";
+  };
+
+  propagatedBuildInputs = [ migen packaging requests pyserial ];
+
+  pythonImportsCheck = [ "litex" ];
+
+  # Tests are broken due to misimporting migen?
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Build your hardware, easily";
+    homepage = "https://github.com/enjoy-digital/litex";
+    changelog = "https://github.com/enjoy-digital/litex/blob/${src.rev}/CHANGES.md";
+    license = with licenses; [ bsd2 ];
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a4c23b75973b..2b07cd8f2f6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6237,6 +6237,8 @@ self: super: with self; {
 
   migen = callPackage ../development/python-modules/migen { };
 
+  litex = callPackage ../development/python-modules/litex { };
+
   mike = callPackage ../development/python-modules/mike { };
 
   milc = callPackage ../development/python-modules/milc { };
