From: "nanophilip" <nanophilip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spyder crash: ModuleNotFoundError: No module named 'zmq'
Date: Sat, 10 Dec 2022 23:50:08 +0000
Message-ID: <205497.c1345410797@nixpkgs.nixlore.dev>
In-Reply-To: <205497@nixpkgs.nixlore.dev>
References: <205497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205497#issuecomment-1345410797
X-GitHub-Login: nanophilip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I experience the same on NixOS 22.11.

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ nix-shell -p spyder
[nix-shell:~]$ spyder
Traceback (most recent call last):
  File "/nix/store/gxjygi935d1q6325v00vprpxscvi47vd-python3.10-spyder-5.4.0/bin/..spyder-wrapped-wrapped", line 6, in <module>
    from spyder.app.start import main
  File "/nix/store/gxjygi935d1q6325v00vprpxscvi47vd-python3.10-spyder-5.4.0/lib/python3.10/site-packages/spyder/app/start.py", line 42, in <module>
    import zmq
ModuleNotFoundError: No module named 'zmq'
```
I also tried another approach that fails with a different error message.
```
$ cat shell.nix
{ pkgs ? import <nixpkgs> {} }:
let
  my-python = pkgs.python3;
  python-with-my-packages = my-python.withPackages (p: with p; [
    pandas
    # requests
    # other python packages you want
    spyder
  ]);
in
pkgs.mkShell {
  packages = [
    python-with-my-packages
    # other dependencies
  ];
}
$ nix-shell shell.nix
[nix-shell:~]$ spyder
Traceback (most recent call last):
  File "/nix/store/gxjygi935d1q6325v00vprpxscvi47vd-python3.10-spyder-5.4.0/bin/..spyder-wrapped-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/gxjygi935d1q6325v00vprpxscvi47vd-python3.10-spyder-5.4.0/lib/python3.10/site-packages/spyder/app/start.py", line 248, in main
    from spyder.app import mainwindow
  File "/nix/store/gxjygi935d1q6325v00vprpxscvi47vd-python3.10-spyder-5.4.0/lib/python3.10/site-packages/spyder/app/mainwindow.py", line 40, in <module>
    requirements.check_path()
  File "/nix/store/gxjygi935d1q6325v00vprpxscvi47vd-python3.10-spyder-5.4.0/lib/python3.10/site-packages/spyder/requirements.py", line 39, in check_path
    show_warning("Spyder must be installed properly "
  File "/nix/store/gxjygi935d1q6325v00vprpxscvi47vd-python3.10-spyder-5.4.0/lib/python3.10/site-packages/spyder/requirements.py", line 32, in show_warning
    raise RuntimeError(message)
RuntimeError: Spyder must be installed properly (e.g. from source: 'python setup.py install'),
or directory '/nix/store/gxjygi935d1q6325v00vprpxscvi47vd-python3.10-spyder-5.4.0/lib/python3.10/site-packages' must be in PYTHONPATH environment variable.
```
### Expected behavior
On NixOS 22.05, Spyder started normally.

### Metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80, NixOS, 22.11 (Raccoon), 22.11.758.e8ec26f41fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
