From: "kidd" <kidd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.urwid: 2.1.0 -> 2.1.1
Date: Mon, 03 Aug 2020 07:32:39 +0000
Message-ID: <94034.c667858825@nixpkgs.nixlore.dev>
In-Reply-To: <94034@nixpkgs.nixlore.dev>
References: <94034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94034#issuecomment-667858825
X-GitHub-Login: kidd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to tackle this, but I recently updated my channels (unstable) and getting this issue with urwid (python2.7).  Here's the logs just in case it's helpful to anyone:

`nixos-rebuild switch -v`
https://gist.github.com/kidd/fe75e247756e2ad18bcc3793633a6c22


trying to build just that package fails in the same way:
```
 ~/programmingStuff/nixpkgs $ nix repl                                                                                                                                                       
 Welcome to Nix version 2.3.7. Type :? for help.                                                                                                                                                                     
 nix-repl> :l ./                                                                                                                                                                                                     
 Added 12175 variables.
 nix-repl> :b python27Packages.urwid     
builder for '/nix/store/4c764s06m509s5a0m91j8gvywp5ipk7i-python2.7-urwid-2.1.1.drv' failed with exit code 1; last 10 log lines:
      self.module)
    File "/nix/store/984x0xnjaf00ms5nh1r1ki3h6qd5q399-python-2.7.18/lib/python2.7/unittest/loader.py", line 130, in loadTestsFromNames
      suites = [self.loadTestsFromName(name, module) for name in names]
    File "/nix/store/984x0xnjaf00ms5nh1r1ki3h6qd5q399-python-2.7.18/lib/python2.7/unittest/loader.py", line 103, in loadTestsFromName
      return self.loadTestsFromModule(obj)
    File "/nix/store/hcdzwm3d90p9qa4082il8ja6n6x1q03b-python2.7-setuptools-44.0.0/lib/python2.7/site-packages/setuptools/command/test.py", line 55, in loadTestsFromModule
      tests.append(self.loadTestsFromName(submodule))
    File "/nix/store/984x0xnjaf00ms5nh1r1ki3h6qd5q399-python-2.7.18/lib/python2.7/unittest/loader.py", line 100, in loadTestsFromName
      parent, obj = obj, getattr(obj, part)
  AttributeError: 'module' object has no attribute 'test_container'
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/4c764s06m509s5a0m91j8gvywp5ipk7i-python2.7-urwid-2.1.1.drv' failed
```
