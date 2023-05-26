From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nar-serve: Fix
Date: Fri, 26 May 2023 02:16:52 +0000
Message-ID: <234116.patch.8dcfb6853c52@nixpkgs.nixlore.dev>
In-Reply-To: <234116@nixpkgs.nixlore.dev>
References: <234116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234116/commits/8dcfb6853c52c6daccd328e7e8c303d063bd3a9c
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nar-serve.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/nar-serve.nix b/nixos/tests/nar-serve.nix
index bb95ccb36911..f6197567b822 100644
--- a/nixos/tests/nar-serve.nix
+++ b/nixos/tests/nar-serve.nix
@@ -27,6 +27,8 @@ import ./make-test-python.nix (
         };
       };
     testScript = ''
+      import os
+
       start_all()
 
       # Create a fake cache with Nginx service the static files
