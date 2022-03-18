From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/37] python3Packages.ansible-runner: disable test that misses an artifact
Date: Fri, 18 Mar 2022 00:09:41 +0000
Message-ID: <164656.patch.59825ffb7b1b@nixpkgs.nixlore.dev>
In-Reply-To: <164656@nixpkgs.nixlore.dev>
References: <164656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164656/commits/59825ffb7b1ba448328864c02d193eff31d3a6b2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-runner/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ansible-runner/default.nix b/pkgs/development/python-modules/ansible-runner/default.nix
index a23f668529d1..56dde54f3457 100644
--- a/pkgs/development/python-modules/ansible-runner/default.nix
+++ b/pkgs/development/python-modules/ansible-runner/default.nix
@@ -52,6 +52,7 @@ buildPythonPackage rec {
     "test_callback_plugin_task_args_leak" # requires internet
     "test_env_accuracy"
     "test_large_stdout_blob" # times out on slower hardware
+    "test_prepare_env_defaults" # missing artifact
   ]
     # test_process_isolation_settings is currently broken on Darwin Catalina
     # https://github.com/ansible/ansible-runner/issues/413
