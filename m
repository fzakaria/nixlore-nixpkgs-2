From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/66] python3Packages.pyshark: disable interface listing test on darwin
Date: Sun, 13 Dec 2026 20:13:02 +0000
Message-ID: <601992.patch.a81a29865ad7@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/a81a29865ad743084dfc667a143ab0eb8e2d31a4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyshark/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyshark/default.nix b/pkgs/development/python-modules/pyshark/default.nix
index 1a6e2c043989..2cd57e0c56e8 100644
--- a/pkgs/development/python-modules/pyshark/default.nix
+++ b/pkgs/development/python-modules/pyshark/default.nix
@@ -90,6 +90,9 @@ buildPythonPackage (finalAttrs: {
     # fails on darwin
     # _pickle.PicklingError: logger cannot be pickled
     "test_iterate_empty_psml_capture"
+    # dumpcap -D segfaults in the sandbox: SCNetworkInterfaceGetLocalizedDisplayName
+    # needs the ICU data in /usr/share/icu
+    "test_get_dumpcap_interface_parameter"
   ];
 
   pythonImportsCheck = [ "pyshark" ];
