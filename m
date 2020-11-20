From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam-run: can't use MIT shared memory
Date: Fri, 20 Nov 2020 19:59:03 +0000
Message-ID: <104412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104412
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It seems to be impossible to use shared memory inside steam-run environment. I'd expect to be able to allow some programs to use MIT shared memory.

**To Reproduce**
Steps to reproduce the behavior:
1. Download Natron (it uses shared memory) [here](https://github.com/NatronGitHub/Natron/releases/download/v2.3.15/Natron-2.3.15-Linux-64-no-installer.tar.xz)
2. Unpack and go to the created directory
3. Install steam-run
4. Run `steam-run ./Natron`

You should get an error:
```
 steam-run ./Natron
Natron Version 2.3.15
Copyright (C) 2013-2018 INRIA and Alexandre Gauthier-Foichat
>>>Use the --help or -h option to print usage.<<<
X Error of failed request:  BadAccess (attempt to access private resource denied)
  Major opcode of failed request:  130 (MIT-SHM)
  Minor opcode of failed request:  1 (X_ShmAttach)
  Serial number of failed request:  270
  Current serial number in output stream:  271
```
**Workaround**
I can force QT not to use MITSHM using:
```
QT_X11_NO_MITSHM=1 steam-run ./Natron
```
but it may be less efficient since it just disable shared memory.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104412
