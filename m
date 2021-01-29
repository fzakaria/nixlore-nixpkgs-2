From: "Varris" <varris@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: Enable CONFIG_UNICODE to support casefold
Date: Fri, 29 Jan 2021 13:33:48 +0000
Message-ID: <111163.patch.35b0fd41705a@nixpkgs.nixlore.dev>
In-Reply-To: <111163@nixpkgs.nixlore.dev>
References: <111163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111163/commits/35b0fd41705a88e80d7b46d07cbb645970d02c20
X-GitHub-Login: varris1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required to mount filesystems with casefold enabled. Fixes #109432
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index b8bb91b3b72c..65c5c3d992ca 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -404,6 +404,8 @@ let
       NLS_ISO8859_1    = module; # VFAT default for the iocharset= mount option
 
       DEVTMPFS = yes;
+
+      UNICODE = whenAtLeast "5.2" yes; # Casefolding support for filesystems
     };
 
     security = {
