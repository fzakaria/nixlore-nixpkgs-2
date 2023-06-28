From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tuxedo-keyboard: add patch to make it build on kernel >= 6.4
Date: Wed, 28 Jun 2023 06:19:38 +0000
Message-ID: <240276.patch.1e22535540fa@nixpkgs.nixlore.dev>
In-Reply-To: <240276@nixpkgs.nixlore.dev>
References: <240276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240276/commits/1e22535540fa4859d30fb0e8ffbeabbfd5826824
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream pr for this is
https://github.com/tuxedocomputers/tuxedo-keyboard/pull/162
---
 .../linux/tuxedo-keyboard/default.nix         |  2 ++
 .../linux/tuxedo-keyboard/dmi_string_in.patch | 24 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/os-specific/linux/tuxedo-keyboard/dmi_string_in.patch

diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
index e40587932c8d..f3b931a242a5 100644
--- a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-SkSv9XHIMU+DplzJBegifBB88/AEGSqOf01GX7rtvXM=";
   };
 
+  patches = [ ./dmi_string_in.patch ];
+
   buildInputs = [
     pahole
     linuxHeaders
diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/dmi_string_in.patch b/pkgs/os-specific/linux/tuxedo-keyboard/dmi_string_in.patch
new file mode 100644
index 000000000000..f23ac6d651aa
--- /dev/null
+++ b/pkgs/os-specific/linux/tuxedo-keyboard/dmi_string_in.patch
@@ -0,0 +1,24 @@
+diff --git a/src/tuxedo_io/tuxedo_io.c b/src/tuxedo_io/tuxedo_io.c
+index f420819..3e0481d 100644
+--- a/src/tuxedo_io/tuxedo_io.c
++++ b/src/tuxedo_io/tuxedo_io.c
+@@ -49,19 +49,6 @@ static u32 id_check_uniwill;
+ 
+ static struct uniwill_device_features_t *uw_feats;
+ 
+-/**
+- * strstr version of dmi_match
+- */
+-static bool dmi_string_in(enum dmi_field f, const char *str)
+-{
+-	const char *info = dmi_get_system_info(f);
+-
+-	if (info == NULL || str == NULL)
+-		return info == str;
+-
+-	return strstr(info, str) != NULL;
+-}
+-
+ static u32 clevo_identify(void)
+ {
+ 	return clevo_get_active_interface_id(NULL) == 0 ? 1 : 0;
