From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.cryptography: Fix CVE-2020-25659
Date: Wed, 28 Oct 2020 13:17:35 +0000
Message-ID: <101929.patch.ecd66d6c9439@nixpkgs.nixlore.dev>
In-Reply-To: <101929@nixpkgs.nixlore.dev>
References: <101929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101929/commits/ecd66d6c94398750625e467ed30841ce800405fd
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cryptography/2.9.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/cryptography/2.9.nix b/pkgs/development/python-modules/cryptography/2.9.nix
index 6a6187e5693d..4282391bfa62 100644
--- a/pkgs/development/python-modules/cryptography/2.9.nix
+++ b/pkgs/development/python-modules/cryptography/2.9.nix
@@ -29,6 +29,14 @@ buildPythonPackage rec {
     sha256 = "0af25w5mkd6vwns3r6ai1w5ip9xp0ms9s261zzssbpadzdr05hx0";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2020-25659.patch";
+      url = "https://github.com/pyca/cryptography/commit/58494b41d6ecb0f56b7c5f05d5f5e3ca0320d494.patch";
+      sha256 = "11a30i32aw1rhlnwj96iwxzhvrbc7v9hjrzwl087v5biiixbl6bi";
+    })
+  ];
+
   outputs = [ "out" "dev" ];
 
   buildInputs = [ openssl ]
