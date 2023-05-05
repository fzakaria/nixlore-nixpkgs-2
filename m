From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix NSS name service (libnss_8.so) is incompatible with Debian/Ubuntu
Date: Fri, 05 May 2023 11:00:31 +0000
Message-ID: <229486.c1536084837@nixpkgs.nixlore.dev>
In-Reply-To: <229486@nixpkgs.nixlore.dev>
References: <229486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229486#issuecomment-1536084837
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @flokli

Yes, /var/run/nscd/socket exists.

FYI, I'm on Ubuntu not NixOS.

Using Ubuntu's `getent passwd $USER`
```
20:53:06.871 >>> process getent [3979723 -> 851] len 19(19)
0000  02 00 00 00 0b 00 00 00  07 00 00 00 70 61 73 73  ............pass
0010  77 64 00                                          wd.
20:53:06.871 >>> process getent [3979723 -> 851] len 19(19)
<redacted>
20:53:06.872 >>> process nscd [851 -> 3979723] len 36(36)
<redacted>
```
The actual output of that command, `getent passwd $USER`, was:
`<user>:x:521549:521549:<name>,:/<home>:/bin/bash`

And using `nix shell nixpkgs#getent`, `getent passwd $USER`
```
20:54:00.775 >>> process getent [3980326 -> 851] len 19(19)
0000  02 00 00 00 0b 00 00 00  07 00 00 00 70 61 73 73  ............pass
0010  77 64 00                                          wd.
20:54:00.776 >>> process getent [3980326 -> 851] len 19(19)
<redacted>
20:54:00.776 >>> process nscd [851 -> 3980326] len 36(36)
<redacted>
```
The actual output of that command, ``getent passwd $USER`, was blank.

To me, it looks like both native and Nix glibs are using the socket, but only the native one is getting the right information.
