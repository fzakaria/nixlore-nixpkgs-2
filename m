From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: esphome v2022.1.4 fails to compile esp32 firmware
Date: Sun, 20 Feb 2022 21:33:10 +0000
Message-ID: <161114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161114
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to compile firmware for my esp modules I get the following error , the version on 21.11 works. but the unstable branch does not.
```
2022-02-20 16:29:32,969 DEBUG > stdout: Building in release mode
2022-02-20 16:29:32,980 DEBUG > stdout: ModuleNotFoundError: No module named 'esptool':
2022-02-20 16:29:32,981 DEBUG > stdout:   File "/nix/store/81j7pziw7wiyyaqjkwdl345slykyia37-platformio-5.2.4/lib/python3.9/site-packages/platformio/builder/main.py", line 189:
2022-02-20 16:29:32,981 DEBUG > stdout:     env.SConscript(item, exports="env")
2022-02-20 16:29:32,981 DEBUG > stdout:   File "/home/mog/.platformio/packages/tool-scons/scons-local-4.3.0/SCons/Script/SConscript.py", line 597:
2022-02-20 16:29:32,982 DEBUG > stdout:     return _SConscript(self.fs, *files, **subst_kw)
2022-02-20 16:29:32,982 DEBUG > stdout:   File "/home/mog/.platformio/packages/tool-scons/scons-local-4.3.0/SCons/Script/SConscript.py", line 285:
2022-02-20 16:29:32,982 DEBUG > stdout:     exec(compile(scriptdata, scriptname, 'exec'), call_stack[-1].globals)
2022-02-20 16:29:32,982 DEBUG > stdout:   File "/home/mog/code/dotfiles/esphome/.esphome/build/fireplace/post_build.py", line 3:
2022-02-20 16:29:32,983 DEBUG > stdout:     import esptool
```
### Steps To Reproduce
Steps to reproduce the behavior:
`esphome -v  dashboard esphome/`
then try to compile any yaml file and it will fail

### Expected behavior
Compile valid yamle files

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161114
