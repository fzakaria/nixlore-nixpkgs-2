From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: fix virtualenv with Python 2.
Date: Sun, 24 May 2020 08:22:55 +0000
Message-ID: <88756.rc429611879@nixpkgs.nixlore.dev>
In-Reply-To: <88756.rc429608890@nixpkgs.nixlore.dev>
References: <88756@nixpkgs.nixlore.dev> <88756.rc429608890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88756#discussion_r429611879
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv/0001-Check-base_prefix-and-base_exec_prefix-for-Python-2.patch b/pkgs/development/python-modules/virtualenv/0001-Check-base_prefix-and-base_exec_prefix-for-Python-2.patch
> @@ -0,0 +1,37 @@
> [...]
> ++++ b/src/virtualenv/discovery/py_info.py
> +@@ -51,13 +51,17 @@ class PythonInfo(object):
> +         self.version = u(sys.version)
> +         self.os = u(os.name)
> +
> ++        config_vars = {} if sys.version_info.major is not 2 else sysconfig._CONFIG_VARS
> ++        base_prefix = config_vars.get("prefix")
> ++        base_exec_prefix = config_vars.get("exec_prefix")

Ah, the `sysconfig._CONFIG_VARS` hold the values of the *original* interpreter.

You may observe this with
```shell
which python3.5
/nix/store/6clz676g768xrshsrwp677nm3n49wsky-python3-3.5.9-env/bin/python3.5

python3.5 -c 'from sysconfig import _CONFIG_VARS; from pprint import pprint; pprint(_CONFIG_VARS)' | grep -i prefix
 'CONFIG_ARGS': "'--prefix=/nix/store/0df1pj661i4m292b0v82gzp0d0i8m6hf-python3-3.5.9' "
 'PYTHONFRAMEWORKPREFIX': '',
 'exec_prefix': '/nix/store/0df1pj661i4m292b0v82gzp0d0i8m6hf-python3-3.5.9',
 'prefix': '/nix/store/0df1pj661i4m292b0v82gzp0d0i8m6hf-python3-3.5.9',
```
