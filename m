From: "winny-" <winny-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: 2.7.4 -> 2.8.0 WIP
Date: Thu, 16 Jun 2022 18:39:39 +0000
Message-ID: <170930.c1158012872@nixpkgs.nixlore.dev>
In-Reply-To: <170930@nixpkgs.nixlore.dev>
References: <170930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170930#issuecomment-1158012872
X-GitHub-Login: winny-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, wanted to mention another edgecase.  It appears some of the tools use this configure flag as a place to look for settings. `--sysconfdir=DIR        read-only single-machine data [PREFIX/etc]`

Example:

```
[root@stargate:/tmp/nut-2.7.4]# upsdrvctl shutdown
Network UPS Tools - UPS driver controller 2.8.0
Can't open /nix/store/ihjlbbblabzxmhjj7dng64a74lf7s2n6-nut-2.8.0/etc/ups.conf: Can't open /nix/store/ihjlbbblabzxmhjj7dng64a74lf7s2n6-nut-2.8.0/etc/ups.conf: No such file or directory
```

Edit:


This works, maybe this variable could be set in the wrapper?

```
[root@stargate:/tmp/nut-2.7.4]# env NUT_CONFPATH=/etc/nut upsdrvctl -t shutdown
Network UPS Tools - UPS driver controller 2.8.0
*** Testing mode: not calling exec/kill
   0.000000     [D2] 
If you're not a NUT core developer, chances are that you're told to enable debugging
to see why a driver isn't working for you. We're sorry for the confusion, but this is
the 'upsdrvctl' wrapper, not the driver you're interested in.

Below you'll find one or more lines starting with 'exec:' followed by an absolute
path to the driver binary and some command line option. This is what the driver
starts and you need to copy and paste that line and append the debug flags to that
line (less the 'exec:' prefix).

Alternately, provide an additional '-d' (lower-case) parameter to 'upsdrvctl' to
pass its current debug level to the launched driver.

   0.000043     [D1] Shutdown UPS: main
   0.000047     [D2] exec:  /nix/store/ihjlbbblabzxmhjj7dng64a74lf7s2n6-nut-2.8.0/bin/usbhid-ups -a main -k

```
