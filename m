From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rare: 1.8.9 -> 1.9.2
Date: Mon, 03 Oct 2022 10:11:30 +0000
Message-ID: <192118.c1265224599@nixpkgs.nixlore.dev>
In-Reply-To: <192118@nixpkgs.nixlore.dev>
References: <192118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192118#issuecomment-1265224599
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be that rare is starting itself again using `python`, and the wrapper in a shell script, leading to this error

```
[GameUtils] INFO: Start new Process: (/nix/store/sz0j8k8ljh7y8qgyfxgqb3ws11bcy4gs-python3-3.10.6/bin/python3.10 /nix/store/imzm7mhdjrqqzblbm538d98mh7ghz525-rare-1.9.1/bin/rare start 01f1e8046e9e433db190a611a0411579)
  File "/nix/store/imzm7mhdjrqqzblbm538d98mh7ghz525-rare-1.9.1/bin/rare", line 2
    PATH=${PATH:+':'$PATH':'}
         ^
SyntaxError: invalid syntax
```

with this patch, this remove the python part in the command line and games are running. Tested on rare 1.9.1.

```
diff --git a/rare/utils/misc.py b/rare/utils/misc.py
index 4492074..5352dac 100644
--- a/rare/utils/misc.py
+++ b/rare/utils/misc.py
@@ -190,6 +190,7 @@ def get_rare_executable() -> List[str]:
         executable = [sys.executable]
 
     executable[0] = os.path.abspath(executable[0])
+    executable.pop(0)
     return executable
```
