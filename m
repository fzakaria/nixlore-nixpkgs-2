From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fix shellcheck SC2148 and SC1008
Date: Mon, 22 Nov 2021 05:22:56 +0000
Message-ID: <146601.rc753951421@nixpkgs.nixlore.dev>
In-Reply-To: <146601.rc753598220@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev> <146601.rc753598220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601#discussion_r753951421
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh b/pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh
> @@ -1,3 +1,4 @@
> +# shellcheck shell=bash

> It is already sh compatible.

Doesn't look like it; see in particular the "In POSIX sh, […]" messages:

```
$ shellcheck --shell=sh pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh

In pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh line 5:
  $*
  ^-- SC2048: Use "$@" (with quotes) to prevent whitespace problems.


In pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh line 8:
    aa_log_success_msg $"$STRING "
                       ^---------^ SC3004: In POSIX sh, $".." is undefined.


In pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh line 10:
    aa_log_failure_msg $"$STRING "
                       ^---------^ SC3004: In POSIX sh, $".." is undefined.


In pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh line 16:
   [ -n "$1" ] && echo -n $1
                       ^-- SC3037: In POSIX sh, echo flags are undefined.
                          ^-- SC2086: Double quote to prevent globbing and word splitting.

Did you mean: 
   [ -n "$1" ] && echo -n "$1"


In pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh line 21:
   [ -n "$1" ] && echo -n $1
                       ^-- SC3037: In POSIX sh, echo flags are undefined.
                          ^-- SC2086: Double quote to prevent globbing and word splitting.

Did you mean: 
   [ -n "$1" ] && echo -n "$1"


In pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh line 26:
   [ -n "$1" ] && echo -n $1
                       ^-- SC3037: In POSIX sh, echo flags are undefined.
                          ^-- SC2086: Double quote to prevent globbing and word splitting.

Did you mean: 
   [ -n "$1" ] && echo -n "$1"


In pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh line 31:
   [ -n "$1" ] && echo -n $1
                       ^-- SC3037: In POSIX sh, echo flags are undefined.
                          ^-- SC2086: Double quote to prevent globbing and word splitting.

Did you mean: 
   [ -n "$1" ] && echo -n "$1"

For more information:
  https://www.shellcheck.net/wiki/SC2048 -- Use "$@" (with quotes) to prevent...
  https://www.shellcheck.net/wiki/SC3004 -- In POSIX sh, $".." is undefined.
  https://www.shellcheck.net/wiki/SC3037 -- In POSIX sh, echo flags are undef...
```
