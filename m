From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme: add missing setrlimit call for lego
Date: Tue, 25 Oct 2022 09:42:07 +0000
Message-ID: <197702.patch.41f861134a7f@nixpkgs.nixlore.dev>
In-Reply-To: <197702@nixpkgs.nixlore.dev>
References: <197702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197702/commits/41f861134a7f0d39dd7fcf8d60026e35734b8b29
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$ sudo journalctl _AUDIT_TYPE_NAME=SECCOMP -f
Oct 25 09:25:07 ***** audit[619521]: SECCOMP auid=4294967295 uid=996
gid=60 ses=4294967295 subj=kernel pid=619521 comm="lego"
exe="/nix/store/pbpkp3yqj5raw05624xscsl5ix1xl73p-lego-4.9.0/bin/lego"
sig=31 arch=c000003e syscall=160 compat=0 ip=0x4043ee code=0x80000000

Otherwise it crashes at startup.
---
 nixos/modules/security/acme/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 1c4a88954b65..5066bcc678c8 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -67,6 +67,8 @@ let
       "~@privileged"
       # 3. then allow the required subset within denied groups
       "@chown"
+      # 4. Lego uses setrlimit
+      "setrlimit"
     ];
   };
 
