From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: fix virtualenv with Python 2.
Date: Sun, 24 May 2020 07:40:18 +0000
Message-ID: <88756.rc429608890@nixpkgs.nixlore.dev>
In-Reply-To: <88756.patch.c5373e9e803a@nixpkgs.nixlore.dev>
References: <88756@nixpkgs.nixlore.dev> <88756.patch.c5373e9e803a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88756#discussion_r429608890
X-GitHub-Login: FRidh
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

This one seems to be a bit weird though. exec_prefix and base_exec_prefix are not the same. Base is that of the original interpreter, whereas non-base is that of the active environment.
