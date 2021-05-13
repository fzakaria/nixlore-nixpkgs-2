From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.9.10_=E2=86=92_2.9.12?=
Date: Thu, 13 May 2021 16:42:07 +0000
Message-ID: <122851.c840684612@nixpkgs.nixlore.dev>
In-Reply-To: <122851@nixpkgs.nixlore.dev>
References: <122851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122851#issuecomment-840684612
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libxslt build log on `HEAD^`:
```
checking for perl... false
Found python in /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/bin/python
PYTHON is pointing at /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/bin/python
  File "<string>", line 1
    import sys; print sys.version[0:3]
                      ^
SyntaxError: invalid syntax
Found Python version
  File "<string>", line 1
    try : import libxml2 ; print 1
                                 ^
SyntaxError: invalid syntax
Warning: Missing libxml2-python
Disabling crypto support
Disabling debug support
Disabling debugger
Enabling profiler
checking for xml2-config... /nix/store/pj89fimswl2c12dazdfy8cyka7037s6r-libxml2-2.9.10-dev/bin/xml2-config
checking for libxml libraries >= 2.6.27... 2.9.10 found
checking whether shared libraries will be built (required for plugins)... yes
checking libxml2 module support... yes
checking that generated files are newer than configure... done
```
vs. `HEAD`
```
Found python in /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/bin/python
PYTHON is pointing at /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/bin/python
  File "<string>", line 1
    import sys; print sys.version[0:3]
                      ^
SyntaxError: invalid syntax
Found Python version
  File "<string>", line 1
    try : import libxml2 ; print 1
                                 ^
SyntaxError: invalid syntax
Warning: Missing libxml2-python
Disabling crypto support
Disabling debug support
Disabling debugger
Enabling profiler
checking for xml2-config... /nix/store/7x1fwg7w6iaa9c068w6a9l13jh1vpwcc-libxml2-2.9.11-dev/bin/xml2-config
configure: error: Could not find libxml2 anywhere, check ftp://xmlsoft.org/.
```
`xml2-config` script does not look significantly different to me.
