From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Thu, 16 Sep 2021 16:14:47 +0000
Message-ID: <137512.c921041789@nixpkgs.nixlore.dev>
In-Reply-To: <137512@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#issuecomment-921041789
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kitty build system only checks for the exit code of the compilation to decide which notification framework to choose. Maybe it prints the error message but exits with code 0? Try something like
```diff
diff --git a/setup.py b/setup.py
index b737c3c7..4561e977 100755
--- a/setup.py
+++ b/setup.py
@@ -232,7 +232,7 @@ def test_compile(cc: str, *cflags: str, src: Optional[str] = None, lang: str = '
     src = src or 'int main(void) { return 0; }'
     p = subprocess.Popen(
         [cc] + list(cflags) + ['-x', lang, '-o', os.devnull, '-'],
-        stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, stdin=subprocess.PIPE,
+        stdin=subprocess.PIPE,
     )
     stdin = p.stdin
     assert stdin is not None
@@ -241,7 +241,9 @@ def test_compile(cc: str, *cflags: str, src: Optional[str] = None, lang: str = '
         stdin.close()
     except BrokenPipeError:
         return False
-    return p.wait() == 0
+    exit_code = p.wait()
+    print('exit_code:', exit_code)
+    return exit_code == 0
 
 
 def first_successful_compile(cc: str, *cflags: str, src: Optional[str] = None, lang: str = 'c') -> str:
```
For me the output is
```
python3 setup.py build  --debug
CC: clang (4, 2)
exit_code: 0
<stdin>:1:10: fatal error: 'UserNotifications/UserNotifications.h' file not
      found
#include <UserNotifications/UserNotifications.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
exit_code: 1
[1/1] Building launcher... done
```
