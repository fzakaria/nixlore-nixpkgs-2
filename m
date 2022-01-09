From: "Brandon Weeks" <me@brandonweeks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: enable DEBUG_LIST
Date: Sun, 09 Jan 2022 20:04:49 +0000
Message-ID: <154181.patch.b39c01b69cb2@nixpkgs.nixlore.dev>
In-Reply-To: <154181@nixpkgs.nixlore.dev>
References: <154181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154181/commits/b39c01b69cb279e54a21b69087cd2b4b4ab98872
X-GitHub-Login: brandonweeks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index a861d38ac662..29653314d1b5 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -449,6 +449,8 @@ let
     };
 
     security = {
+      # https://googleprojectzero.blogspot.com/2019/11/bad-binder-android-in-wild-exploit.html
+      DEBUG_LIST                       = yes;
       # Detect writes to read-only module pages
       DEBUG_SET_MODULE_RONX            = { optional = true; tristate = whenOlder "4.11" "y"; };
       RANDOMIZE_BASE                   = option yes;
