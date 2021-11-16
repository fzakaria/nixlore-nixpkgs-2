From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] retroarch: fix editorconfig error on hashes.json
Date: Tue, 16 Nov 2021 20:11:12 +0000
Message-ID: <146295.patch.bf93ad6b391a@nixpkgs.nixlore.dev>
In-Reply-To: <146295@nixpkgs.nixlore.dev>
References: <146295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146295/commits/bf93ad6b391adebe3ab25be54d3b70e0f14fe0f7
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/retroarch/hashes.json | 2 +-
 pkgs/misc/emulators/retroarch/update.py   | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/retroarch/hashes.json b/pkgs/misc/emulators/retroarch/hashes.json
index f0a119c6ef5f..541881c9ed0e 100644
--- a/pkgs/misc/emulators/retroarch/hashes.json
+++ b/pkgs/misc/emulators/retroarch/hashes.json
@@ -510,4 +510,4 @@
         "sha256": "VstPh0oMEZ7/ts58NjZxBYZZx/7dRTYePhDIQMu0WOo=",
         "fetchSubmodules": false
     }
-}
\ No newline at end of file
+}
diff --git a/pkgs/misc/emulators/retroarch/update.py b/pkgs/misc/emulators/retroarch/update.py
index c562ff61173f..f560420c38bf 100755
--- a/pkgs/misc/emulators/retroarch/update.py
+++ b/pkgs/misc/emulators/retroarch/update.py
@@ -129,6 +129,7 @@ def main():
     info(f"Generating '{HASHES_PATH}'...")
     with open(HASHES_PATH, "w") as f:
         f.write(json.dumps(repo_hashes, indent=4))
+        f.write("\n")
     info("Finished!")
 
 
