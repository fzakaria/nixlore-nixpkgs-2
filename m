From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane_backends: disable parallel install
Date: Sun, 09 Apr 2023 20:40:06 +0000
Message-ID: <225339.c1501208860@nixpkgs.nixlore.dev>
In-Reply-To: <225339@nixpkgs.nixlore.dev>
References: <225339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225339#issuecomment-1501208860
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah there is actually a difference hidden deep in the diff: the broken sane has one more symlik:
![image](https://user-images.githubusercontent.com/12595971/230795408-5c254b2a-d62e-4cf0-a9b5-cf43fc7b7a90.png)

```
$  ls {broken,fixed}_sane/lib/{sane/,}libsane.so.1 -lah
ls: impossible d'accéder à 'fixed_sane/lib/sane/libsane.so.1': No such file or directory
lrwxrwxrwx 31 root root 16  1 janv.  1970 broken_sane/lib/libsane.so.1 -> libsane.so.1.2.1
lrwxrwxrwx 35 root root 26  1 janv.  1970 broken_sane/lib/sane/libsane.so.1 -> libsane-xerox_mfp.so.1.2.1
lrwxrwxrwx 31 root root 16  1 janv.  1970 fixed_sane/lib/libsane.so.1 -> libsane.so.1.2.1
```
and a symlink from libsane.so to libsane-xerox_mfp.so does not make sense. maybe it breaks everything.
