From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos python test driver: handle machines with periods in hostnames
Date: Mon, 27 Jul 2020 18:32:21 +0000
Message-ID: <94022.patch.35a0c0a803d4@nixpkgs.nixlore.dev>
In-Reply-To: <94022@nixpkgs.nixlore.dev>
References: <94022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94022/commits/35a0c0a803d4d79beb9f718ee95b8f2e3e02dd44
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test-driver.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 7b8d5803aa5a..d05227bc5579 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -216,7 +216,7 @@ class Machine:
             if cmd:
                 match = re.search("run-(.+)-vm$", cmd)
                 if match:
-                    self.name = match.group(1)
+                    self.name = match.group(1).replace(".", "_")
 
         self.script = args.get("startCommand", self.create_startcommand(args))
 
