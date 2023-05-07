From: "Jiehong" <Jiehong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yed: cannot build derivation "cannot find zipfile directory"
Date: Sun, 07 May 2023 19:07:03 +0000
Message-ID: <107756.c1537519288@nixpkgs.nixlore.dev>
In-Reply-To: <107756@nixpkgs.nixlore.dev>
References: <107756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107756#issuecomment-1537519288
X-GitHub-Login: Jiehong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is happening again on 22.11, but now it's just yed 3.22:

```
$ nix-shell -p yed
(...log hidden...)
building '/nix/store/j1nwvwb30zj05fj16w5qc6zdk95nzhw6-source.drv'...

trying https://www.yworks.com/resources/yed/demo/yEd-3.22.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   219  100   219    0     0     42      0  0:00:05  0:00:05 --:--:--    54
100  192k  100  192k    0     0  36834      0  0:00:05  0:00:05 --:--:-- 36834
unpacking source archive /build/yEd-3.22.zip
[/build/yEd-3.22.zip]
  End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /build/yEd-3.22.zip or
        /build/yEd-3.22.zip.zip, and cannot find /build/yEd-3.22.zip.ZIP, period.
do not know how to unpack source archive /build/yEd-3.22.zip
error: builder for '/nix/store/j1nwvwb30zj05fj16w5qc6zdk95nzhw6-source.drv' failed with exit code 1;
       last 10 log lines:
       > 100  192k  100  192k    0     0  36834      0  0:00:05  0:00:05 --:--:-- 36834
       > unpacking source archive /build/yEd-3.22.zip
       > [/build/yEd-3.22.zip]
       >   End-of-central-directory signature not found.  Either this file is not
       >   a zipfile, or it constitutes one disk of a multi-part archive.  In the
       >   latter case the central directory and zipfile comment will be found on
       >   the last disk(s) of this archive.
       > unzip:  cannot find zipfile directory in one of /build/yEd-3.22.zip or
       >         /build/yEd-3.22.zip.zip, and cannot find /build/yEd-3.22.zip.ZIP, period.
       > do not know how to unpack source archive /build/yEd-3.22.zip
       For full logs, run 'nix log /nix/store/j1nwvwb30zj05fj16w5qc6zdk95nzhw6-source.drv'.
error: 1 dependencies of derivation '/nix/store/i7br438hn347d859vig0y11y381qfg4b-yEd-3.22.drv' failed to build
```
