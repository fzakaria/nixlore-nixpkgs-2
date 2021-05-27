From: "jasontbradshaw" <jasontbradshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: Fix Blu-ray ISO playback
Date: Thu, 27 May 2021 01:40:05 +0000
Message-ID: <122597.c849249547@nixpkgs.nixlore.dev>
In-Reply-To: <122597@nixpkgs.nixlore.dev>
References: <122597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122597#issuecomment-849249547
X-GitHub-Login: jasontbradshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking at it!

I would love to use a version of `libudfread` from nixpkgs, but I was unable to locate it or an equivalent already in the repo, and hence went this route.

The contents of that archive look like this, for reference:
```
libudfread-1.1.0
├── bootstrap
├── ChangeLog
├── configure.ac
├── COPYING
├── examples
│   ├── udfcat.c
│   └── udfls.c
├── m4
│   └── attributes.m4
├── Makefile.am
└── src
    ├── blockinput.h
    ├── default_blockinput.c
    ├── default_blockinput.h
    ├── ecma167.c
    ├── ecma167.h
    ├── udfread.c
    ├── udfread.h
    ├── udfread.pc.in
    ├── udfread-version.c
    └── udfread-version.h.in
```

From what I can tell, my changes tell Kodi where the source code for `libudfread` lives and Kodi then includes it in the build rather than relying on an existing external library. I believe I found this URL by delving through the Kodi source, so apparently they expect this situation on some platforms and provide the source for this purpose.

There's nothing _stopping_ us from finding someone who publishes this library and then including it, but I went this route only because it seemed like the path of least resistance.

As far as I can tell `libudfread` doesn't really have anything to do with _Blu-ray specifically_, but more with reading the [UDF structure of disc images](https://en.wikipedia.org/wiki/Universal_Disk_Format) that Blu-ray happens to use. Kodi seems to [already include](https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/applications/video/kodi/unwrapped.nix#L13) the various Blu-ray libraries as part of its build since I didn't need to do anything else to get it working after making this change.

I haven't actually checked to see whether the patched/un-patched Kodi versions will play a Blu-ray _disc_ directly as opposed to an _image_ of one, but I can check that as well as I have the required hardware on hand. I could also try to cook up a minimal disc image that makes it easy to test for the problem, one that's not ~50GB in size.
