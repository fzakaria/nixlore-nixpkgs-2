From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests/home-assistant: Check dependencies arrive in the PYTHONPATH
Date: Sun, 19 Feb 2023 05:29:22 +0000
Message-ID: <217089.patch.9bf8744a732f@nixpkgs.nixlore.dev>
In-Reply-To: <217089@nixpkgs.nixlore.dev>
References: <217089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217089/commits/9bf8744a732fad91482a66c28c5462a683be727c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both extraPackages and derived packages from extraComponents should
be present in the units PYTHONPATH environment variable.
---
 nixos/tests/home-assistant.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
index 0c2176c261cf..aec4784e9c5f 100644
--- a/nixos/tests/home-assistant.nix
+++ b/nixos/tests/home-assistant.nix
@@ -132,6 +132,12 @@ in {
         return out
 
 
+    def get_unit_property(property) -> str:
+        exit, out = hass.execute(f"systemctl show --property={property} home-assistant.service")
+        assert exit == 0
+        return out
+
+
     def wait_for_homeassistant(cursor):
         hass.wait_until_succeeds(f"journalctl --after-cursor='{cursor}' -u home-assistant.service | grep -q 'Home Assistant initialized in'")
 
@@ -150,6 +156,12 @@ in {
         hass.wait_for_open_port(8123)
         hass.succeed("curl --fail http://localhost:8123/lovelace")
 
+    with subtest("Check that optional dependencies are in the PYTHONPATH"):
+        env = get_unit_property("Environment")
+        python_path = env.split("PYTHONPATH=")[1].split()[0]
+        for package in ["colorama", "paho-mqtt", "psycopg2"]:
+            assert package in python_path, f"{package} not in PYTHONPATH"
+
     with subtest("Check that declaratively configured components get setup"):
         journal = get_journal_since(cursor)
         for domain in ["emulated_hue", "wake_on_lan"]:
