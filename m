From: "Victor Fuentes" <vmfuentes64@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] systemd: Add "/run/current-system/sw/" to DEFAULT_PATH_NORMAL
Date: Wed, 22 Mar 2023 17:16:22 +0000
Message-ID: <222569.patch.d2b0a30657c2@nixpkgs.nixlore.dev>
In-Reply-To: <222569@nixpkgs.nixlore.dev>
References: <222569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222569/commits/d2b0a30657c29e8072ab528db72eae9a7810358a
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows flatpaks launched with dbus to find the flatpak executable if installed.
---
 ...-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/0015-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch b/pkgs/os-specific/linux/systemd/0015-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
index 06efb13ff6f2..cd12055b1aab 100644
--- a/pkgs/os-specific/linux/systemd/0015-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
+++ b/pkgs/os-specific/linux/systemd/0015-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
@@ -19,8 +19,8 @@ index 22d3632e6e..1e8bbb242b 100644
  
 -#define DEFAULT_PATH_NORMAL PATH_SBIN_BIN("/usr/local/") ":" PATH_SBIN_BIN("/usr/")
 -#define DEFAULT_PATH_NORMAL_NULSTR PATH_SBIN_BIN_NULSTR("/usr/local/") PATH_SBIN_BIN_NULSTR("/usr/")
-+#define DEFAULT_PATH_NORMAL "@defaultPathNormal@"
-+#define DEFAULT_PATH_NORMAL_NULSTR "@defaultPathNormal@\0"
++#define DEFAULT_PATH_NORMAL "@defaultPathNormal@" ":" PATH_SBIN_BIN("/run/current-system/sw/")
++#define DEFAULT_PATH_NORMAL_NULSTR "@defaultPathNormal@\0" PATH_SBIN_BIN_NULSTR("/run/current-system/sw/")
  #define DEFAULT_PATH_SPLIT_USR DEFAULT_PATH_NORMAL ":" PATH_SBIN_BIN("/")
  #define DEFAULT_PATH_SPLIT_USR_NULSTR DEFAULT_PATH_NORMAL_NULSTR PATH_SBIN_BIN_NULSTR("/")
 -#define DEFAULT_PATH_COMPAT PATH_SPLIT_SBIN_BIN("/usr/local/") ":" PATH_SPLIT_SBIN_BIN("/usr/") ":" PATH_SPLIT_SBIN_BIN("/")
