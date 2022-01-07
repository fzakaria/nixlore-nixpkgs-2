From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mercurial: 5.9.3 -> 6.0.1, enable check phase
Date: Fri, 07 Jan 2022 18:00:09 +0000
Message-ID: <146451.c1007614069@nixpkgs.nixlore.dev>
In-Reply-To: <146451@nixpkgs.nixlore.dev>
References: <146451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146451#issuecomment-1007614069
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build throws an error during the checkout phase:
```
running 8 tests
.^[(B.^[(B.^[(B.^[(B.^[(B.^[(B.^[(B.^[(B
test result: ok^[(B. 8 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.59s

make[1]: Leaving directory '/tmp/nix-build-mercurial-6.0.1.drv-0/mercurial-6.0.1'
cd tests && python3 run-tests.py --blacklist blacklists/nix --timeout 1800
running 980 tests using 24 parallel processes
sssss.ss..............s..s..s..s.............s.ss.s..s....sss.........ss.........s....s............s......s..s...s...s....ss...........s..s.......ss...............s.........................s...........................$
--- /tmp/nix-build-mercurial-6.0.1.drv-0/mercurial-6.0.1/tests/test-remotefilelog-permissions.t
+++ /tmp/nix-build-mercurial-6.0.1.drv-0/mercurial-6.0.1/tests/test-remotefilelog-permissions.t.err
@@ -43,8 +43,79 @@
   $ umask 002
   $ mkdir $CACHEDIR
   $ hg -q clone --shallow ssh://user@dummy/master shallow2 --config remotefilelog.cachegroup="`id -g -n`"
-  1 files fetched over 1 fetches - (1 misses, 0.00% hit ratio) over * (glob)
+  ** unknown exception encountered, please report by visiting
+  ** https://mercurial-scm.org/wiki/BugTracker
+  ** Python 3.9.9 (main, Nov 15 2021, 18:05:17) [GCC 10.3.0]
+  ** Mercurial Distributed SCM (version 6.0.1)
+  ** Extensions loaded: rebase, remotefilelog, strip
+  Traceback (most recent call last):
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/hgext/remotefilelog/shallowutil.py", line 482, in setstickygroupdir
+      os.chmod(path, 0o2775)
+  PermissionError: [Errno 1] Operation not permitted: b'$TESTTMP/hgcache'
+
+  During handling of the above exception, another exception occurred:
+
+  Traceback (most recent call last):
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/bin/hg", line 61, in <module>
+      dispatch.run()
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/dispatch.py", line 144, in run
+      status = dispatch(req)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/dispatch.py", line 250, in dispatch
+      status = _rundispatch(req)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/dispatch.py", line 294, in _rundispatch
+      ret = _runcatch(req) or 0
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/dispatch.py", line 470, in _runcatch
+      return _callcatch(ui, _runcatchfunc)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/dispatch.py", line 480, in _callcatch
+      return scmutil.callcatch(ui, func)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/scmutil.py", line 153, in callcatch
+      return func()
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/dispatch.py", line 460, in _runcatchfunc
+      return _dispatch(req)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/dispatch.py", line 1273, in _dispatch
+      return runcommand(
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/hgext/remotefilelog/__init__.py", line 580, in runcommand
+      return orig(lui, repo, *args, **kwargs)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/dispatch.py", line 918, in runcommand
+      ret = _runcommand(ui, options, cmd, d)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/dispatch.py", line 1285, in _runcommand
+      return cmdfunc()
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/dispatch.py", line 1271, in <lambda>
+      d = lambda: util.checksignature(func)(ui, *args, **strcmdopt)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/util.py", line 1888, in check
+      return func(*args, **kwargs)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/util.py", line 1888, in check
+      return func(*args, **kwargs)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/hgext/remotefilelog/__init__.py", line 427, in cloneshallow
+      orig(ui, repo, *args, **opts)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/util.py", line 1888, in check
+      return func(*args, **kwargs)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/commands.py", line 1955, in clone
+      r = hg.clone(
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/mercurial/hg.py", line 957, in clone
+      exchange.pull(
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/hgext/remotefilelog/__init__.py", line 357, in pull_shallow
+      setupclient(self.ui, self.unfiltered())
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/hgext/remotefilelog/__init__.py", line 474, in setupclient
+      shallowrepo.wraprepo(repo)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/hgext/remotefilelog/shallowrepo.py", line 337, in wraprepo
+      makeunionstores(repo)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/hgext/remotefilelog/shallowrepo.py", line 107, in makeunionstores
+      cachecontent, cachemetadata = makecachestores(repo)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/hgext/remotefilelog/shallowrepo.py", line 59, in makecachestores
+      cachecontent = contentstore.remotefilelogcontentstore(
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/hgext/remotefilelog/contentstore.py", line 164, in __init__
+      super(remotefilelogcontentstore, self).__init__(*args, **kwargs)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/hgext/remotefilelog/basestore.py", line 54, in __init__
+      shallowutil.mkstickygroupdir(self.ui, path)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/hgext/remotefilelog/shallowutil.py", line 509, in mkstickygroupdir
+      setstickygroupdir(path, gid, ui.warn)
+    File "/tmp/nix-build-mercurial-6.0.1.drv-0/hgtests.h6fqo4ry/install/lib/python/hgext/remotefilelog/shallowutil.py", line 485, in setstickygroupdir
+      warn(_(b'unable to chown/chmod on %s: %s\n') % (path, ex))
+  TypeError: %b requires a bytes-like object, or an object that implements __bytes__, not 'PermissionError'
+  [1]
   $ ls -ld $CACHEDIR/11
-  drwxrws* $TESTTMP/hgcache/11 (glob)
+  ls: cannot access '$TESTTMP/hgcache/11': $ENOENT$
+  [2]

 #endif

ERROR: test-remotefilelog-permissions.t output changed
!....s..s............s.....s................................................................s................................................

```
