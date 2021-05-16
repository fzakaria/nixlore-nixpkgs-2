From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MacOS: Python shebang issue
Date: Sun, 16 May 2021 06:55:24 +0000
Message-ID: <123067.c841777940@nixpkgs.nixlore.dev>
In-Reply-To: <123067@nixpkgs.nixlore.dev>
References: <123067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123067#issuecomment-841777940
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `NIX_PYTHONEXECUTABLE` was introduced in this PR: https://github.com/NixOS/nixpkgs/pull/65454

It works by setting `sys.executable` in Python.
https://github.com/NixOS/nixpkgs/blob/3280de8b8c4f1f1f93a6fde62ad16b92be1c03f4/pkgs/development/interpreters/python/sitecustomize.py#L31-L35

---

#### pip uses `sys.executable` for deciding on what shebang to use when creating `_build/pip/bin/ipython`.

*ScriptMaker._get_shebang()*
https://github.com/pypa/pip/blob/e6414d6db6db37951988f6f2b11ec530ed0b191d/src/pip/_vendor/distlib/scripts.py#L164

*get_executable()*
https://github.com/pypa/pip/blob/e6414d6db6db37951988f6f2b11ec530ed0b191d/src/pip/_vendor/distlib/util.py#L312

**This code puts double quotes around our executable if it contains spaces, and doesn't start with a double quote:**
*enquote_executable(executable)* https://github.com/pypa/pip/blob/e6414d6db6db37951988f6f2b11ec530ed0b191d/src/pip/_vendor/distlib/scripts.py#L63

**This code creates the exec-multiline shebang if it detects any spaces in the shebang (or we exceed the maximum shebang-length):**
*ScriptMaker._build_shebang():*
https://github.com/pypa/pip/blob/e6414d6db6db37951988f6f2b11ec530ed0b191d/src/pip/_vendor/distlib/scripts.py#L147-L155
