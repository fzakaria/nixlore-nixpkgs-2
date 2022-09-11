From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] pythonPackages.pythonRelaxDepsHook: cleanup unpacked folder
Date: Sun, 11 Sep 2022 18:22:57 +0000
Message-ID: <190824.patch.de5951f3c2da@nixpkgs.nixlore.dev>
In-Reply-To: <190824@nixpkgs.nixlore.dev>
References: <190824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190824/commits/de5951f3c2dad844f7589228d6b9eb0bf606587c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or it will end up in the dist output.
---
 .../interpreters/python/hooks/python-relax-deps-hook.sh        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
index 82231ee3adc6..d404c6021f4f 100644
--- a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
@@ -80,6 +80,9 @@ pythonRelaxDepsHook() {
         @pythonInterpreter@ -m wheel pack "$unpack_dir/$pkg_name"
     done
 
+    # Remove the folder since it will otherwise be in the dist output.
+    rm -rf "$unpack_dir"
+
     popd
 }
 
