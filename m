From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.pytest-xdist is non-deterministic
Date: Fri, 24 Sep 2021 07:53:39 +0000
Message-ID: <139292.c926423244@nixpkgs.nixlore.dev>
In-Reply-To: <139292@nixpkgs.nixlore.dev>
References: <139292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139292#issuecomment-926423244
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only diff is in some pycache files `.../python3.9/site-packages/xdist/__pycache__/__init__.cpython-39-pytest-6.2.5.pyc`:

```diff
$ diffoscope '/nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0' '/nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0.check'
--- /nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0
+++ /nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0.check
│   --- /nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0/lib
├── +++ /nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0.check/lib
│ │   --- /nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0/lib/python3.9
│ ├── +++ /nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0.check/lib/python3.9
│ │ │   --- /nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0/lib/python3.9/site-packages
│ │ ├── +++ /nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0.check/lib/python3.9/site-packages
│ │ │ │   --- /nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0/lib/python3.9/site-packages/xdist
│ │ │ ├── +++ /nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0.check/lib/python3.9/site-packages/xdist
│ │ │ │ │   --- /nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0/lib/python3.9/site-packages/xdist/__pycache__
│ │ │ │ ├── +++ /nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0.check/lib/python3.9/site-packages/xdist/__pycache__
│ │ │ │ │ │   --- /nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0/lib/python3.9/site-packages/xdist/__pycache__/__init__.cpython-39-pytest-6.2.5.pyc
│ │ │ │ │ ├── +++ /nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0.check/lib/python3.9/site-packages/xdist/__pycache__/__init__.cpython-39-pytest-6.2.5.pyc
│ │ │ │ │ │ @@ -1,8 +1,8 @@
│ │ │ │ │ │ -00000000: 610d 0d0a 0000 0000 bd10 3561 3101 0000  a.........5a1...
│ │ │ │ │ │ +00000000: 610d 0d0a 0000 0000 ae81 4d61 3101 0000  a.........Ma1...
│ │ │ │ │ │  00000010: e300 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │ │ │ │  00000020: 0002 0000 0040 0000 0073 4a00 0000 6400  .....@...sJ...d.
│ │ │ │ │ │  00000030: 6401 6c00 5a01 6400 6401 6c02 6d03 0200  d.l.Z.d.d.l.m...
│ │ │ │ │ │  00000040: 0100 6d04 5a05 0100 6400 6402 6c06 6d07  ..m.Z...d.d.l.m.
│ │ │ │ │ │  00000050: 5a07 6d08 5a08 6d09 5a09 6d0a 5a0a 0100  Z.m.Z.m.Z.m.Z...
│ │ │ │ │ │  00000060: 6400 6403 6c0b 6d0c 5a0d 0100 6700 6404  d.d.l.m.Z...g.d.
│ │ │ │ │ │  00000070: a201 5a0e 6401 5300 2905 e900 0000 004e  ..Z.d.S.)......N
```

What are they? Could it an effect of missing propagated `pytest` inputs (and thus cache is built against different version of pytest)?
