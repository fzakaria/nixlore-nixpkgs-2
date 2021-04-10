From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: init at 0.0.45
Date: Sat, 10 Apr 2021 16:10:04 +0000
Message-ID: <118340.c817159892@nixpkgs.nixlore.dev>
In-Reply-To: <118340@nixpkgs.nixlore.dev>
References: <118340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118340#issuecomment-817159892
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda it doesn't work.
I ran `qmk` and it returns this, no matter what args:
```
Could not find module dotty-dict!
Could not find module hjson!
Could not find module jsonschema!
Could not find module pygments!

Would you like to install the required Python modules? [y/n] y

/nix/store/5470xw15wnn972ap0c4f7q642z4nvh6f-python3-3.8.8/bin/python3.8: No module named pip
Error: %s: %s ('ModuleNotFoundError', ModuleNotFoundError("No module named 'pygments'"))
Traceback (most recent call last):
  File "/nix/store/hr3rr1s3gjdvpkd11m5dg0rghij83jxj-qmk-0.0.45/lib/python3.8/site-packages/qmk_cli/script_qmk.py", line 99, in main
    import qmk.cli  # noqa
  File "/home/nix/qmk_firmware/lib/python/qmk/cli/__init__.py", line 9, in <module>
    from . import c2json
  File "/home/nix/qmk_firmware/lib/python/qmk/cli/c2json.py", line 7, in <module>
    import qmk.keymap
  File "/home/nix/qmk_firmware/lib/python/qmk/keymap.py", line 8, in <module>
    from pygments.lexers.c_cpp import CLexer
ModuleNotFoundError: No module named 'pygments'
```
I do not have python installed, nor pip - so those modules should be added as dependencies.
