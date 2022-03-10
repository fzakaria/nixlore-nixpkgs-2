From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scons: 4.1.0 -> 4.3.0
Date: Thu, 10 Mar 2022 21:47:02 +0000
Message-ID: <163183.c1064534121@nixpkgs.nixlore.dev>
In-Reply-To: <163183@nixpkgs.nixlore.dev>
References: <163183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163183#issuecomment-1064534121
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could I get a patch added to this? (To give a better out-of-box experience for us NixOS users) Namely:


```
diff --git a/../base/SCons/Platform/posix.py b/SCons/Platform/posix.py
index 75b6c0b..0bfb461 100644
--- a/../base/SCons/Platform/posix.py
+++ b/SCons/Platform/posix.py
@@ -28,6 +28,7 @@ will usually be imported through the generic SCons.Platform.Platform()
 selection method.
 """
 
+import os
 import platform
 import subprocess
 
@@ -82,7 +83,7 @@ def generate(env):
 
     if 'ENV' not in env:
         env['ENV']        = {}
-    env['ENV']['PATH']    = '/usr/local/bin:/opt/bin:/bin:/usr/bin:/snap/bin'
+    env['ENV']['PATH']    = os.environ["PATH"]
     env['OBJPREFIX']      = ''
     env['OBJSUFFIX']      = '.o'
     env['SHOBJPREFIX']    = '$OBJPREFIX'
```
