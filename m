From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/test-driver: add meta block
Date: Wed, 19 Jan 2022 21:38:34 +0000
Message-ID: <155730.patch.de64360ba865@nixpkgs.nixlore.dev>
In-Reply-To: <155730@nixpkgs.nixlore.dev>
References: <155730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155730/commits/de64360ba8657e581f2759127c1ff2f899e4f7a6
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index f5d9d0f022f5..1b2b97edd977 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -29,4 +29,9 @@ python3Packages.buildPythonApplication rec {
     pylint --errors-only --enable=unused-import ${src}/test_driver
     black --check --diff ${src}/test_driver
   '';
+
+  meta = {
+    maintainers = with lib.maintainers; [ synthetica tfc ];
+    homepage = "https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests";
+  };
 }
