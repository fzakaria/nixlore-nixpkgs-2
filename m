From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: 4.12.6 -> 4.13.3
Date: Sat, 19 Dec 2020 16:47:28 +0000
Message-ID: <105486.c748497131@nixpkgs.nixlore.dev>
In-Reply-To: <105486@nixpkgs.nixlore.dev>
References: <105486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105486#issuecomment-748497131
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.13.3 is out by now.

The build system warns about the lack of `icu`, so I'd add it.

Additionally, Python 3 is supported since Samba 4.10, so switching does not break anything (I'm running a domain controller with it which works fine).
From the 4.13 changelog:
> This is also the last release where it will be possible to build Samba (just the file server) with Python versions 2.6 and 2.7.
> Samba 4.14 to be released in March 2021 will require Python 3.6 or later to build.

io_uring won't work unless you do
```nix
{
  nativeBuildInputs = [ patchelf ];
  postFixup = ''
    p="$out/lib/samba/vfs/io_uring.so"
    patchelf --set-rpath "$(patchelf --print-rpath "$p"):${liburing.lib}/lib" "$p"
  '';
}
```

However, you can not use the domain controller functionality unless you do
```nix
{
  nativeBuildInputs = [ python3.pkgs.wrapPython ];
  pythonPath = [ python3.pkgs.dnspython tdb ];
  postFixup = ''
    wrapPythonPrograms
  '';
}
```
