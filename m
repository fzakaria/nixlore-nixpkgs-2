From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] linux/hardened/update.py: commit updates in order
Date: Sun, 21 Jun 2020 12:17:32 +0000
Message-ID: <91225.patch.90c8ef22b558@nixpkgs.nixlore.dev>
In-Reply-To: <91225@nixpkgs.nixlore.dev>
References: <91225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91225/commits/90c8ef22b55865c3193eeff92660ccc0850c21b3
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2ad58536c7ed0f0a0d5434d63067011f531e0c5)
---
 pkgs/os-specific/linux/kernel/hardened/update.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/update.py b/pkgs/os-specific/linux/kernel/hardened/update.py
index 7960f1264f85..be955efbb53b 100755
--- a/pkgs/os-specific/linux/kernel/hardened/update.py
+++ b/pkgs/os-specific/linux/kernel/hardened/update.py
@@ -227,7 +227,8 @@ for release in repo.get_releases():
             releases[kernel_key] = release_info
 
 # Update hardened-patches.json for each release.
-for kernel_key, release_info in releases.items():
+for kernel_key in sorted(releases.keys()):
+    release_info = releases[kernel_key]
     release = release_info.release
     version = release_info.version
     version_str = release.tag_name
