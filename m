From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey_78 fails to build on staging
Date: Sun, 22 Nov 2020 11:59:38 +0000
Message-ID: <104483.c731736853@nixpkgs.nixlore.dev>
In-Reply-To: <104483@nixpkgs.nixlore.dev>
References: <104483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104483#issuecomment-731736853
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing the indent on the python 3.7+ patch (see diff below) didn't change the situation. Did you mean something else in the patches?


```diff
diff --git a/pkgs/development/interpreters/python/cpython/3.7/fix-finding-headers-when-cross-compiling.patch b/pkgs/development/interpreters/python/cpython/3.7/fix-finding-headers-when-cross-compiling.patch
index 543e267e94b..12020586582 100644
--- a/pkgs/development/interpreters/python/cpython/3.7/fix-finding-headers-when-cross-compiling.patch
+++ b/pkgs/development/interpreters/python/cpython/3.7/fix-finding-headers-when-cross-compiling.patch
@@ -36,16 +36,16 @@ index 37feae5df7..6d4ad06696 100644
 -        python_dir = 'python' + get_python_version() + build_flags
 -        return os.path.join(prefix, "include", python_dir)
 +        if prefix is None:
-+          if plat_specific:
-+            return get_config_var('CONFINCLUDEPY')
-+          else:
-+            return get_config_var('INCLUDEPY')
++            if plat_specific:
++                return get_config_var('CONFINCLUDEPY')
++            else:
++                return get_config_var('INCLUDEPY')
 +        else:
-+          python_dir = 'python' + get_python_version() + build_flags
-+          return os.path.join(prefix, "include", python_dir)
++            python_dir = 'python' + get_python_version() + build_flags
++            return os.path.join(prefix, "include", python_dir)
      elif os.name == "nt":
 +        if prefix is None:
-+          prefix = plat_specific and BASE_EXEC_PREFIX or BASE_PREFIX
++            prefix = plat_specific and BASE_EXEC_PREFIX or BASE_PREFIX
          if python_build:
              # Include both the include and PC dir to ensure we can find
              # pyconfig.h
```
