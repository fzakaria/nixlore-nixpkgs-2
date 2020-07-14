From: "Claudio Bley" <cbley@exa-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-modules.opt-einsum: Fix broken build since upgrading numpy
Date: Tue, 14 Jul 2020 11:47:45 +0000
Message-ID: <93107.patch.d5adacfde583@nixpkgs.nixlore.dev>
In-Reply-To: <93107@nixpkgs.nixlore.dev>
References: <93107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93107/commits/d5adacfde583289dc2f55373064bf28b63f468ee
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test was broken since upgrading the numpy module because they
changed the exception type from `TypeError` to `ValueError`.
---
 .../python-modules/opt-einsum/default.nix           |  2 ++
 .../python-modules/opt-einsum/test-value_error.diff | 13 +++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/python-modules/opt-einsum/test-value_error.diff

diff --git a/pkgs/development/python-modules/opt-einsum/default.nix b/pkgs/development/python-modules/opt-einsum/default.nix
index 6bf0e451f040..fd76a64c52cf 100644
--- a/pkgs/development/python-modules/opt-einsum/default.nix
+++ b/pkgs/development/python-modules/opt-einsum/default.nix
@@ -17,6 +17,8 @@ buildPythonPackage rec {
     pytest
   '';
 
+  patches = [ ./test-value_error.diff ];
+
   meta = with lib; {
     description = "Optimizing NumPy's einsum function with order optimization and GPU support.";
     homepage = "https://github.com/dgasmith/opt_einsum";
diff --git a/pkgs/development/python-modules/opt-einsum/test-value_error.diff b/pkgs/development/python-modules/opt-einsum/test-value_error.diff
new file mode 100644
index 000000000000..1220fa821c90
--- /dev/null
+++ b/pkgs/development/python-modules/opt-einsum/test-value_error.diff
@@ -0,0 +1,13 @@
+diff --git a/opt_einsum/tests/test_input.py b/opt_einsum/tests/test_input.py
+index e5c1677..54ea059 100644
+--- a/opt_einsum/tests/test_input.py
++++ b/opt_einsum/tests/test_input.py
+@@ -34,7 +34,7 @@ def test_type_errors():
+         contract("", 0, out='test')
+ 
+     # order parameter must be a valid order
+-    with pytest.raises(TypeError):
++    with pytest.raises(ValueError):
+         contract("", 0, order='W')
+ 
+     # casting parameter must be a valid casting
