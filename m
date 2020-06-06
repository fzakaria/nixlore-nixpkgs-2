From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromiumBeta and chromiumDev are broken on master, chromiumBeta broken on 20.03
Date: Sat, 06 Jun 2020 09:34:36 +0000
Message-ID: <89615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89615
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`chromiumBeta` has a broken hash (did upstream replace sources, or did we fail to update hashes while bumping?):
```
building '/nix/store/qpvspc2g5lkhkcxgn89nzk6h72m29zh4-chromium-84.0.4147.38.tar.xz.drv'...

trying https://commondatastorage.googleapis.com/chromium-browser-official/chromium-84.0.4147.38.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  805M  100  805M    0     0  2447k      0  0:05:37  0:05:37 --:--:-- 3617k
hash mismatch in fixed-output derivation '/nix/store/134dgi84yakr1sff3pk3xgfzpbd3qn9y-chromium-84.0.4147.38.tar.xz':
  wanted: sha256:1zy5174admqhb9phpnjb6a20llxbvzfh16cdgj8gh1xk1qjbdlhl
  got:    sha256:1di0fhhv6lljc2b50i0i8qx5y5xswgxz1bimpda790sb3b1xsdzx
cannot build derivation '/nix/store/4nxx71af812mc8nizzrrbldvzdhfh84j-chromium-unwrapped-84.0.4147.38.drv': 1 dependencies couldn't be built
```
`chromiumDev` fails to build, as `yasm_assemble.gni` isn't found in the sources (did we bump without checking it built)?
```
./ios/build/bots/scripts/run_test.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/bb3qs85kiq78rb6q2sdivannsch14b0f-python-2.7.18/bin/python"
./ios/chrome/test/wpt/tools/run_cwt_chromedriver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/bb3qs85kiq78rb6q2sdivannsch14b0f-python-2.7.18/bin/python"
configuring
Traceback (most recent call last):
  File "build/linux/unbundle/replace_gn_files.py", line 84, in <module>
    sys.exit(DoMain(sys.argv[1:]))
  File "build/linux/unbundle/replace_gn_files.py", line 68, in DoMain
    os.path.join(source_tree_root, path + '.orig'))
  File "/nix/store/bb3qs85kiq78rb6q2sdivannsch14b0f-python-2.7.18/lib/python2.7/shutil.py", line 96, in copyfile
    with open(src, 'rb') as fsrc:
IOError: [Errno 2] No such file or directory: '/build/chromium-85.0.4158.4/third_party/yasm/yasm_assemble.gni'
builder for '/nix/store/vx10ksckjlkami4xzawfnh68i06k4iw8-chromium-unwrapped-85.0.4158.4.drv' failed with exit code 1
```
I get the same has mismatch for `chromiumBeta` on release-20.03, btw:
```
building '/nix/store/qpvspc2g5lkhkcxgn89nzk6h72m29zh4-chromium-84.0.4147.38.tar.xz.drv'...

trying https://commondatastorage.googleapis.com/chromium-browser-official/chromium-84.0.4147.38.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  805M  100  805M    0     0  3895k      0  0:03:31  0:03:31 --:--:-- 3641k
hash mismatch in fixed-output derivation '/nix/store/134dgi84yakr1sff3pk3xgfzpbd3qn9y-chromium-84.0.4147.38.tar.xz':
  wanted: sha256:1zy5174admqhb9phpnjb6a20llxbvzfh16cdgj8gh1xk1qjbdlhl
  got:    sha256:1di0fhhv6lljc2b50i0i8qx5y5xswgxz1bimpda790sb3b1xsdzx
cannot build derivation '/nix/store/gsdw46wi5axzdn3rpqnpxxzg02mk85l9-chromium-unwrapped-84.0.4147.38.drv': 1 dependencies couldn't be built
```
`chromiumDev` seems to build on release-20.03, at least it doesn't fail with the same error as on master, and is already running for some minutes ;-)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89615
