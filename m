From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic Games Launcher Cannot see other installed protons, nor use proton
Date: Wed, 25 May 2022 18:18:57 +0000
Message-ID: <171077.c1137674462@nixpkgs.nixlore.dev>
In-Reply-To: <171077@nixpkgs.nixlore.dev>
References: <171077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171077#issuecomment-1137674462
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, today I will throw an updated version on [NUR](https://nur.nix-community.org/repos/wolfangaukang/), but using the .deb instead of the AppImage so I can customize the internals. The idea is using `legendary` and `gogdl` from nixpkgs and my NUR repo respectively and patching some of the code from the `app.asar`. Can you please try from it and see how it goes @jrgiacone?

Hi I tried, but no matter what im getting a different error now with it stating FileNotFoundError: [Errno 2] No such file or directory: '/home/jrgiacone/.config/heroic/tools/proton/Proton-GE-Proton7-18/files/bin/wine64'

however the file is most definitely there, same with any version of proton @WolfangAukang
```
[cli] INFO: Logging in...
[Core] INFO: Trying to re-use existing login session...
[cli] INFO: Checking for updates...
[Core] INFO: Getting authentication token...
[cli] INFO: Launching 4f272a49a39742b795d63e1f483a7c7d...
Proton: Upgrading prefix from 7.0-100 to GE-Proton7-18 (/home/jrgiacone/Games/Heroic/Prefixes/whileTrueLearn/)
Proton: Prefix has an invalid version?! You may want to back up user files and delete this prefix.
Traceback (most recent call last):
  File "/home/jrgiacone/.config/heroic/tools/proton/Proton-GE-Proton7-18/proton", line 1597, in <module>
    rc = g_session.run()
  File "/home/jrgiacone/.config/heroic/tools/proton/Proton-GE-Proton7-18/proton", line 1555, in run
    rc = self.run_proc([g_proton.wine64_bin, "c:\\windows\\system32\\steam.exe"] + sys.argv[2:] + self.cmdlineappend)
  File "/home/jrgiacone/.config/heroic/tools/proton/Proton-GE-Proton7-18/proton", line 1533, in run_proc
    return subprocess.call(args, env=local_env, stderr=self.log_file, stdout=self.log_file)
  File "/nix/store/1zby0qylgvhdsxca67baccfrygbsi27n-python3-3.8.13/lib/python3.8/subprocess.py", line 340, in call
    with Popen(*popenargs, **kwargs) as p:
  File "/nix/store/1zby0qylgvhdsxca67baccfrygbsi27n-python3-3.8.13/lib/python3.8/subprocess.py", line 858, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/1zby0qylgvhdsxca67baccfrygbsi27n-python3-3.8.13/lib/python3.8/subprocess.py", line 1704, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: '/home/jrgiacone/.config/heroic/tools/proton/Proton-GE-Proton7-18/files/bin/wine64'
```
