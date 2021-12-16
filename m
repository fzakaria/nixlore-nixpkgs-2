From: "MalteT" <MalteT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: radicale_infcloud out of date
Date: Thu, 16 Dec 2021 16:16:44 +0000
Message-ID: <150983.c995966809@nixpkgs.nixlore.dev>
In-Reply-To: <150983@nixpkgs.nixlore.dev>
References: <150983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150983#issuecomment-995966809
X-GitHub-Login: MalteT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They've added a dependency on Radicale which I just removed in my overlay, but there might be a better way:
```diff
diff --git a/setup.py b/setup.py
index 0e1bf2a..c3bae30 100755
--- a/setup.py
+++ b/setup.py
@@ -23,4 +23,4 @@ setup(
     platforms="Any",
     packages=["radicale_infcloud"],
     package_data={"radicale_infcloud": web_data},
-    install_requires=["radicale>=3.0.0"])
+    install_requires=[])
```
