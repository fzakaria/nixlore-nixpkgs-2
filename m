From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] test-driver.py: handle qemu process exit
Date: Sat, 10 Jul 2021 09:11:36 +0000
Message-ID: <129829.patch.8403e00de5c7@nixpkgs.nixlore.dev>
In-Reply-To: <129829@nixpkgs.nixlore.dev>
References: <129829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129829/commits/8403e00de5c78cdad685cb518da16da493d5cdaa
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test-driver.py | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 7f4dd5963c92..021acc825a8e 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -449,6 +449,8 @@ class Machine:
 
         while True:
             chunk = self.shell.recv(4096).decode(errors="ignore")
+            if len(chunk) == 0:
+                 raise Exception(f"command `{command}` failed (qemu died)")
             match = status_code_pattern.match(chunk)
             if match:
                 output += match[1]
@@ -608,7 +610,8 @@ class Machine:
             self.start()
 
             tic = time.time()
-            self.shell.recv(1024)
+            if self.shell.recv(1024) == 0:
+                 raise Exception("connect failed (qemu died)")
             # TODO: Timeout
             toc = time.time()
 
