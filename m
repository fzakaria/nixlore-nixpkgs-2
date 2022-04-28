From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: awscli2: Not building on unstable (x86_64)
Date: Thu, 28 Apr 2022 13:32:36 +0000
Message-ID: <170777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170777
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to build my configuration file. It contains `awscli2`. I'm getting the following issue:
```
error: builder for '/nix/store/dkc8f19bwhawl042qr6ngpbf4kh8qdbj-python3.9-awscrt-0.12.4.drv' failed with exit code 1;
       last 10 log lines:
       >     super().run_command(command)
       >   File "/nix/store/xi8ha1k3mjpmnmmi5fp7fmq41f2wwghm-python3.9-setuptools-61.2.0/lib/python3.9/site-packages/setuptools/_distutils/dist.py", line 986, in run_command
       >     cmd_obj.run()
       >   File "setup.py", line 208, in run
       >     self._build_dependency(lib)
       >   File "setup.py", line 201, in _build_dependency
       >     subprocess.check_call(build_cmd)
       >   File "/nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/lib/python3.9/subprocess.py", line 373, in check_call
       >     raise CalledProcessError(retcode, cmd)
       > subprocess.CalledProcessError: Command '['/nix/store/28lglq8yh2d19dq3rfsksrzijc5yljrl-cmake-3.22.3/bin/cmake', '--build', './', '--config', 'RelWithDebInfo', '--target', 'install', '--parallel', '12']' returned non-zero exit status 2.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nixos-rebuild` test

### Expected behavior
No errors when building

### Screenshots

### Additional context
Using flakes and using nixos-unstable.

### Notify maintainers

@bhipple @davegallant

### Metadata
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220411_f7276bc`
 - channels(root): `"nixos-21.11, old-nixos-21.05"`
 - channels(bjorn): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170777
