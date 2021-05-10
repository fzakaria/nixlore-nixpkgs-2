From: "Thilo Uttendorfer" <tlo@sengaya.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Add link to upstream pull request
Date: Mon, 10 May 2021 12:04:05 +0000
Message-ID: <122442.patch.4c83ff5e1278@nixpkgs.nixlore.dev>
In-Reply-To: <122442@nixpkgs.nixlore.dev>
References: <122442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122442/commits/4c83ff5e127888fb4274b13d424ae91ad6927dfa
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-lint/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
index fd869d0720c1..c6d66bc53155 100644
--- a/pkgs/development/python-modules/ansible-lint/default.nix
+++ b/pkgs/development/python-modules/ansible-lint/default.nix
@@ -51,6 +51,9 @@ buildPythonPackage rec {
   ];
 
   postPatch = ''
+    # Both patches are addressed in https://github.com/ansible-community/ansible-lint/pull/1549
+    # and should be removed once merged upstream
+
     # fixes test_get_yaml_files_umlaut and test_run_inside_role_dir
     substituteInPlace src/ansiblelint/file_utils.py \
       --replace 'os.path.join(root, name)' 'os.path.normpath(os.path.join(root, name))'
