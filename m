From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jedi: fix tests for darwin
Date: Fri, 29 Oct 2021 18:42:10 +0000
Message-ID: <143716.patch.99bbba31ed1a@nixpkgs.nixlore.dev>
In-Reply-To: <143716@nixpkgs.nixlore.dev>
References: <143716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143716/commits/99bbba31ed1a99a0235f4fd28888c27d2be17a7a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jedi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
index 4e4aa0a94f18..814c8acbf91f 100644
--- a/pkgs/development/python-modules/jedi/default.nix
+++ b/pkgs/development/python-modules/jedi/default.nix
@@ -40,6 +40,9 @@ buildPythonPackage rec {
   disabledTests = [
     # Assertions mismatches with pytest>=6.0
     "test_completion"
+
+    # sensitive to platform, causes false negatives on darwin
+    "test_import"
   ] ++ lib.optionals (stdenv.isAarch64 && pythonOlder "3.9") [
     # AssertionError: assert 'foo' in ['setup']
     "test_init_extension_module"
