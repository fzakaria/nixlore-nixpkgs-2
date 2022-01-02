From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Remove applications that depend on python2Packages
Date: Sun, 02 Jan 2022 03:47:19 +0000
Message-ID: <153151.c1003659318@nixpkgs.nixlore.dev>
In-Reply-To: <153151@nixpkgs.nixlore.dev>
References: <153151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153151#issuecomment-1003659318
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No objection from me for removing `pyrit`. However, I don't believe we need to mark `wifite2` as broken, since `pyrit` is only an optional dependency for `wifite2`.

There is a failing test without it.

```pytb
======================================================================
ERROR: testAnalyze (test_Handshake.TestHandshake)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/test_Handshake.py", line 27, in testAnalyze
    hs.analyze()
  File "/build/source/wifite/model/handshake.py", line 127, in analyze
    self.divine_bssid_and_essid()
  File "/build/source/wifite/model/handshake.py", line 38, in divine_bssid_and_essid
    pairs = self.pyrit_handshakes()  # Find bssid/essid pairs that have handshakes in Pyrit
  File "/build/source/wifite/model/handshake.py", line 109, in pyrit_handshakes
    return Pyrit.bssid_essid_with_handshakes(
  File "/build/source/wifite/tools/pyrit.py", line 28, in bssid_essid_with_handshakes
    pyrit = Process(command, devnull=False)
  File "/build/source/wifite/util/process.py", line 93, in __init__
    self.pid = Popen(command, stdout=sout, stderr=serr, stdin=stdin, cwd=cwd, bufsize=bufsize)
  File "/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/lib/python3.9/subprocess.py", line 951, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/lib/python3.9/subprocess.py", line 1821, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'pyrit'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/source/tests/test_Handshake.py", line 29, in testAnalyze
    exit()
  File "/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/lib/python3.9/_sitebuiltins.py", line 26, in __call__
    raise SystemExit(code)
SystemExit: None
```

It should be skipped because it is decorated with the following, but it isn't.

```python
@unittest.skipUnless(Process.exists('pyrit'), 'pyrit is missing')
```

So I replaced that and it still tries to execute the test.

```diff
diff --git a/pkgs/tools/networking/wifite2/default.nix b/pkgs/tools/networking/wifite2/default.nix
index 44227dcce2a..9463c1c20c9 100644
--- a/pkgs/tools/networking/wifite2/default.nix
+++ b/pkgs/tools/networking/wifite2/default.nix
@@ -24,6 +24,11 @@ python3.pkgs.buildPythonApplication rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace tests/test_Handshake.py \
+      --replace "@unittest.skipUnless(Process.exists('pyrit'), 'pyrit is missing')" "@unittest.skip"
+  '';
+
   propagatedBuildInputs = [
     aircrack-ng
     wireshark-cli
```

Feel free to push a fix.
