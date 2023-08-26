From: "NerveCoordinator" <NerveCoordinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `Houdini 19.5.569` license server not installed
Date: Sat, 26 Aug 2023 08:41:33 +0000
Message-ID: <251551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251551
X-GitHub-Login: NerveCoordinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Building houdini does not also install the necessary license server to use the program. It claims root is necessary in order to do so.

### Steps to reproduce
Download houdini-19.5.569-linux_x86_64_gcc9.3.tar.gz from https://www.sidefx.com/download/daily-builds/ 
```
nix-store --add-fixed sha256 houdini-19.5.569-linux_x86_64_gcc9.3.tar.gz
nix-shell -p houdini
```
(Note the log will only show up the first time the command is successfully run. Unsure how to force it to rebuild for demonstration purposes)
It was a bit slow to boot at first, but eventually the GUI did appear, but says there is no license server available.

## Technical details
Produced log from `nix-shell -p houdini`:
```
(...) 
created 5990 symlinks in user environment
building '/nix/store/gn5darb43qidvpxid546ihvp6bibvm6m-houdini-19.5.569-fhs.drv'...
building '/nix/store/fvlc4wkj64jjc0k3qfj07pn3082g5iaa-houdini-19.5.569-bwrap.drv'...
source root is houdini-19.5.569-linux_x86_64_gcc9.3
setting SOURCE_DATE_EPOCH to timestamp 1680066683 of file houdini-19.5.569-linux_x86_64_gcc9.3/mime/application-x-picnc.xml
patching sources
configuring
no configure script, doing nothing
building
no Makefile or custom buildPhase, doing nothing
installing
patching script interpreter paths in houdini.install
houdini.install: interpreter directive changed from "#!/bin/bash" to "/nix/store/8fv91097mbh5049i9rglc73dx6kjg3qk-bash-5.2-p15/bin/bash"
./houdini.install: line 3001: clear: command not found

    4344320K is the space required to install selections...
    260855628K is available on /nix/store/ic39s28l4rjpmsz871pym3p3i0wy1v77-houdini-runtime-19.5.569

    Commencing installation of selected modules.
    This may take a few minutes...
    
    Installing: Houdini in /nix/store/ic39s28l4rjpmsz871pym3p3i0wy1v77-houdini-runtime-19.5.569
ln: failed to create symbolic link '/opt/hfs19.5': No such file or directory
    Houdini install successful
You must be root to install the license server, not installing

    
    Houdini 19.5 Installation completed.
    

    Please read /nix/store/ic39s28l4rjpmsz871pym3p3i0wy1v77-houdini-runtime-19.5.569/Readme.txt
    for instructions on how to run Houdini.
    

We hope you enjoy using Houdini 19.5
Thank you.
building '/nix/store/jbrvx58vl6rfk2l50k7y5wdv40kn70lj-houdini-19.5.569.drv'...
```
In particular, this line tells us there's a problem:
```
You must be root to install the license server, not installing
```


Attempting to start the license server manually yields
```
[nix-shell:~]$ steam-run /nix/store/ic39s28l4rjpmsz871pym3p3i0wy1v77-houdini-runtime-19.5.569/houdini/sbin/sesinetd
id: ‘www-data’: no such user
id: ‘sesinetd’: no such user
```
Trying to add those users with
```
{
  users.users.www-data = {
    isSystemUser = true;
    group = "www-data";
  };

  users.users.sesinetd = {
    isSystemUser = true;
    group = "sesinetd";
  };

  users.groups.www-data = {};
  users.groups.sesinetd = {};
}
```
yields
```
[nix-shell:~]$ steam-run /nix/store/ic39s28l4rjpmsz871pym3p3i0wy1v77-houdini-runtime-19.5.569/houdini/sbin/sesinetd
chgrp: cannot access '/usr/lib/sesi': No such file or directory
chgrp: cannot access '/usr/lib/sesi/licenses': No such file or directory
chgrp: cannot access '/usr/lib/sesi/licenses.disabled': No such file or directory
chgrp: cannot access '/usr/lib/sesi/sesinetd_peak_usage.bin': No such file or directory
chgrp: changing group of '/tmp/houdini_temp/sesinetd.log': Invalid argument
chgrp: cannot access '/usr/lib/sesi': No such file or directory
chgrp: cannot access '/usr/lib/sesi/licenses': No such file or directory
chgrp: cannot access '/usr/lib/sesi/licenses.disabled': No such file or directory
chgrp: cannot access '/usr/lib/sesi/sesinetd_peak_usage.bin': No such file or directory
chgrp: changing group of '/tmp/houdini_temp/sesinetd.log': Invalid argument
```
I am assuming these are the files it wanted to install and didn't.
(steam-run is probably not the right tool for the job but it makes the executable run at all which is progress for me.)


Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.113, NixOS, 22.11 (Raccoon), 22.11.20230703.ea4c80b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05, nixos-unstable"`
 - channels(vantage): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

## Discussion
Now theoretically I could actually purchase a license as the 'use SideFX as a license server' does appear to work, but they explicitly don't let you use the Apprentice (free trial) license and that at the same time. This precludes testing if the software actually runs properly.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/houdini/default.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/houdini/runtime.nix
But looking at the actual nix expression for this it seems to imply that the license server was intended to work. They explicitly attempt to install the license server there with `--install-license`. 

https://www.reddit.com/r/archlinux/comments/f45fis/unable_to_run_sidefx_houdini/
Apparently the license server has to be a systemd service. But I don't see that being done in the nix expression, so I'm clearly missing something important. 

Is there some step I am missing here? Is there a more proper way to build the package than `nix-shell -p houdini` which invokes root somehow?
Is there an existing way to install the license server separately?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251551
