From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_libxml2:_2.9.12_=E2=86=92_2.9.13?=
Date: Sun, 20 Feb 2022 14:52:12 +0000
Message-ID: <161071.c1046254817@nixpkgs.nixlore.dev>
In-Reply-To: <161071@nixpkgs.nixlore.dev>
References: <161071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161071#issuecomment-1046254817
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently failing in `buildPhase` on some libtool weirdness, maybe we should just switch to CMake for now (but that might cause other problems or dependency cycle):

```
  CCLD     libxml2mod.la
libtool:   error: only absolute run-paths are allowed
make[4]: *** [Makefile:602: libxml2mod.la] Error 1
make[4]: Leaving directory '/build/libxml2-2.9.13/python'
```

I am bisecting it at the moment. **Edit:** points to https://gitlab.gnome.org/GNOME/libxml2/-/commit/85a35ba068c7b4e639bbe01db1e09263d910199c
