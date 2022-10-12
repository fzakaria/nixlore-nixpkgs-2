From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mac-fdisk & pdisk: init
Date: Wed, 12 Oct 2022 20:04:42 +0000
Message-ID: <193551.rc993849272@nixpkgs.nixlore.dev>
In-Reply-To: <193551.rc993801340@nixpkgs.nixlore.dev>
References: <193551@nixpkgs.nixlore.dev> <193551.rc993801340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193551#discussion_r993849272
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/mac-fdisk/default.nix b/pkgs/tools/system/mac-fdisk/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    description = "68K and PowerPC Mac disk partitioning utility, Adélie Linux version";
> +    homepage = "https://git.adelielinux.org/adelie/packages/-/tree/master/user/mac-fdisk";
> +    license = with licenses; [
> +      hpnd # original license statements seems to match this
> +      gpl2Only # marked as such by many distros, Debian added this to manpages, unsure if Only or Plus
> +    ];
> +    maintainers = with maintainers; [ OPNA2608 ];
> +    platforms = platforms.linux; # this seems to have Mac OS support, but not macOS support. unsure about BSDs

Comment from `SCSIStuff.h`:
```c
/*
 * Note: this must be SCSI.h from Universal Headers 2.0 - the current version
 * of Think C headers still has the "old" header without SCSI Manager 4.3 support.
 */
```
Universal Headers (2.0), Think C and SCSI Manager 4.3 refer to *really ooold* Apple programming things. This isn't exactly my area of expertise but as an example: I believe SCSI Manager 4.3 debuted on System 7.5, which predates the Mac OS branding - Mac OS 7.6 being the first of such releases in 1997.

I tried to compile this on macOS 10.13, but it errors out:
```console
pdisk.c:35:10: fatal error: 'SIOUX.h' file not found
#include <SIOUX.h>
         ^~~~~~~~~
```
I found an [archived article about porting UNIX software to the Macintosh from 2000](http://preserve.mactech.com/articles/mactech/Vol.16/16.07/CommandLinePorting/index.html) which mentions this header under `CodeWarrior SIOUX Console`, which refers to the [Metrowerks CodeWarrior IDE/toolchain](https://en.wikipedia.org/wiki/CodeWarrior). This implies to me that we'd need a toolchain whose last Mac release was back in 2003…

Thus I'd consider this unsupported under what we in Nixpkgs mean with macOS.
