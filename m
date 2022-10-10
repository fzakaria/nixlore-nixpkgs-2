From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proxychains{,-ng}: swap priority 4 and 5 in get_config_path
Date: Mon, 10 Oct 2022 13:19:19 +0000
Message-ID: <195368.patch.05d202078cbc@nixpkgs.nixlore.dev>
In-Reply-To: <195368@nixpkgs.nixlore.dev>
References: <195368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195368/commits/05d202078cbcb35ded977a48ac0d697b319e63a0
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/proxychains-ng/default.nix     |  1 +
 ...-priority-4-and-5-in-get_config_path.patch | 25 +++++++++++++++++++
 pkgs/tools/networking/proxychains/default.nix |  2 ++
 ...-priority-4-and-5-in-get_config_path.patch | 25 +++++++++++++++++++
 4 files changed, 53 insertions(+)
 create mode 100644 pkgs/tools/networking/proxychains-ng/swap-priority-4-and-5-in-get_config_path.patch
 create mode 100644 pkgs/tools/networking/proxychains/swap-priority-4-and-5-in-get_config_path.patch

diff --git a/pkgs/tools/networking/proxychains-ng/default.nix b/pkgs/tools/networking/proxychains-ng/default.nix
index 12b3932b8f99..4d652e810e5a 100644
--- a/pkgs/tools/networking/proxychains-ng/default.nix
+++ b/pkgs/tools/networking/proxychains-ng/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
       url = "https://github.com/rofl0r/proxychains-ng/commit/9b42da71f4df7b783cf07a58ffa095e293c43380.patch";
       sha256 = "sha256-tYv9XP51WtsjaoklwQk3D/MQceoOvtdMwBraECt6AXQ=";
     })
+    ./swap-priority-4-and-5-in-get_config_path.patch
   ];
 
   installFlags = [
diff --git a/pkgs/tools/networking/proxychains-ng/swap-priority-4-and-5-in-get_config_path.patch b/pkgs/tools/networking/proxychains-ng/swap-priority-4-and-5-in-get_config_path.patch
new file mode 100644
index 000000000000..05d5546e674e
--- /dev/null
+++ b/pkgs/tools/networking/proxychains-ng/swap-priority-4-and-5-in-get_config_path.patch
@@ -0,0 +1,25 @@
+diff --git a/src/common.c b/src/common.c
+index 1da1c45..fb68ada 100644
+--- a/src/common.c
++++ b/src/common.c
+@@ -113,13 +113,13 @@ char *get_config_path(char* default_path, char* pbuf, size_t bufsize) {
+ 	if(check_path(path))
+ 		goto have;
+ 
+-	// priority 4: $SYSCONFDIR/proxychains.conf
+-	path = SYSCONFDIR "/" PROXYCHAINS_CONF_FILE;
++	// priority 4: /etc/proxychains.conf
++	path = "/etc/" PROXYCHAINS_CONF_FILE;
+ 	if(check_path(path))
+ 		goto have;
+ 
+-	// priority 5: /etc/proxychains.conf
+-	path = "/etc/" PROXYCHAINS_CONF_FILE;
++	// priority 5: $SYSCONFDIR/proxychains.conf
++	path = SYSCONFDIR "/" PROXYCHAINS_CONF_FILE;
+ 	if(check_path(path))
+ 		goto have;
+ 
+-- 
+2.37.2
+
diff --git a/pkgs/tools/networking/proxychains/default.nix b/pkgs/tools/networking/proxychains/default.nix
index df692f372c87..3acb95172eea 100644
--- a/pkgs/tools/networking/proxychains/default.nix
+++ b/pkgs/tools/networking/proxychains/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
     sha256 = "083xdg6fsn8c2ns93lvy794rixxq8va6jdf99w1z0xi4j7f1nyjw";
   };
 
+  patches = [ ./swap-priority-4-and-5-in-get_config_path.patch ];
+
   postPatch = ''
     # Suppress compiler warning. Remove it when upstream fix arrives
     substituteInPlace Makefile --replace "-Werror" "-Werror -Wno-stringop-truncation"
diff --git a/pkgs/tools/networking/proxychains/swap-priority-4-and-5-in-get_config_path.patch b/pkgs/tools/networking/proxychains/swap-priority-4-and-5-in-get_config_path.patch
new file mode 100644
index 000000000000..dd2c3031184c
--- /dev/null
+++ b/pkgs/tools/networking/proxychains/swap-priority-4-and-5-in-get_config_path.patch
@@ -0,0 +1,25 @@
+diff --git a/src/common.c b/src/common.c
+index 1ca612a..7c21377 100644
+--- a/src/common.c
++++ b/src/common.c
+@@ -37,13 +37,13 @@ char *get_config_path(char* default_path, char* pbuf, size_t bufsize) {
+ 	if(check_path(path))
+ 		return path;
+ 
+-	// priority 4: $SYSCONFDIR/proxychains.conf
+-	path = SYSCONFDIR "/" PROXYCHAINS_CONF_FILE;
++	// priority 4: /etc/proxychains.conf
++	path = "/etc/" PROXYCHAINS_CONF_FILE;
+ 	if(check_path(path))
+ 		return path;
+ 
+-	// priority 5: /etc/proxychains.conf
+-	path = "/etc/" PROXYCHAINS_CONF_FILE;
++	// priority 5: $SYSCONFDIR/proxychains.conf
++	path = SYSCONFDIR "/" PROXYCHAINS_CONF_FILE;
+ 	if(check_path(path))
+ 		return path;
+ 
+-- 
+2.37.2
+
