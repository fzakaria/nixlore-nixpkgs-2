From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-runner: Make less flakey
Date: Thu, 21 Oct 2021 18:14:00 +0000
Message-ID: <142498.patch.70ac98ab5d6a@nixpkgs.nixlore.dev>
In-Reply-To: <142498@nixpkgs.nixlore.dev>
References: <142498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142498/commits/70ac98ab5d6a539557624b84b169461b609f5e26
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix the corner case where the pattern is split across two chunks
---
 nixos/lib/test-driver/test-driver.py | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 3ee8b3227c61..70a9ada3f3c1 100755
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -590,13 +590,13 @@ class Machine:
         self.shell.send(out_command.encode())
 
         output = ""
-        status_code_pattern = re.compile(r"(.*)\|\!=EOF\s+(\d+)")
+        status_code_pattern = re.compile(r"(.*)\|\!=EOF\s+(\d+)", flags=re.DOTALL)
 
         while True:
             chunk = self.shell.recv(4096).decode(errors="ignore")
-            match = status_code_pattern.match(chunk)
+            match = status_code_pattern.match(output + chunk)
             if match:
-                output += match[1]
+                output = match[1]
                 status_code = int(match[2])
                 return (status_code, output)
             output += chunk
