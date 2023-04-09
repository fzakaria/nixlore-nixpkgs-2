From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sommelier/update.py: fix
Date: Sun, 09 Apr 2023 12:53:31 +0000
Message-ID: <225418.patch.a811235719d8@nixpkgs.nixlore.dev>
In-Reply-To: <225418@nixpkgs.nixlore.dev>
References: <225418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225418/commits/a811235719d820fcaa0b00df84296221267f999b
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sommelier/update.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/window-managers/sommelier/update.py b/pkgs/applications/window-managers/sommelier/update.py
index 03898c9ccdd8..c4bc077ba72d 100755
--- a/pkgs/applications/window-managers/sommelier/update.py
+++ b/pkgs/applications/window-managers/sommelier/update.py
@@ -27,6 +27,8 @@ with urlopen('https://chromiumdash.appspot.com/cros/download_serving_builds_csv?
     platform_version = []
 
     for line in reader:
+        if line[cr_stable_index] == "no update":
+            continue
         this_chrome_version = list(map(int, line[cr_stable_index].split('.')))
         this_platform_version = list(map(int, line[cros_stable_index].split('.')))
         chrome_version = max(chrome_version, this_chrome_version)
