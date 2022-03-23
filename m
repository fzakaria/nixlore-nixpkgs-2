From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty0.24.4 : "ld: -stack_size option can only be used when linking a main executable" in aarch64-darwin
Date: Wed, 23 Mar 2022 06:54:12 +0000
Message-ID: <165387.c1075987268@nixpkgs.nixlore.dev>
In-Reply-To: <165387@nixpkgs.nixlore.dev>
References: <165387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165387#issuecomment-1075987268
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apply the patch work:
```console
diff --git a/setup.py b/setup.py
index 688e770..fcfe52b 100755
--- a/setup.py
+++ b/setup.py
@@ -199,7 +199,7 @@ def get_python_flags(cflags: List[str]) -> List[str]:
         ldlib = sysconfig.get_config_var('VERSION')
         if ldlib:
             libs += [f'-lpython{ldlib}{sys.abiflags}']
-        libs += (sysconfig.get_config_var('LINKFORSHARED') or '').split()
+        libs += sysconfig.get_config_var('LINKFORSHARED').replace('-Wl,-stack_size,1000000', '').split()
     return libs
```
