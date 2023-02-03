From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolutionWithPlugins: wrap with evolution schema
Date: Fri, 03 Feb 2023 22:26:15 +0000
Message-ID: <214413.c1416482834@nixpkgs.nixlore.dev>
In-Reply-To: <214413@nixpkgs.nixlore.dev>
References: <214413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214413#issuecomment-1416482834
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work fine.
wrapper changes as expected:

```diff
--- wrapper-old	1970-01-01 01:00:01.000000000 +0100
+++ wrapper-new	1970-01-01 01:00:01.000000000 +0100
@@ -1,3 +1,9 @@
 #! /nix/store/qqa28hmysc23yy081d178jfd9a1yk8aw-bash-5.2-p15/bin/bash -e
 export EDS_EXTRA_PREFIXES='/nix/store/gj2z9p3pghdyb1j706yw71q1w67iaj02-evolution-3.46.3:/nix/store/3pb6bxmgkr24nqnsndclxpl1j67rz3mj-evolution-ews-3.46.3'
-exec -a "$0" "/nix/store/b814b3mfsfzxjabb6bn275vlx6jdn8xw-evolution-with-plugins/libexec/.evolution-calendar-factory-wrapped_"  "$@"
+XDG_DATA_DIRS=${XDG_DATA_DIRS:+':'$XDG_DATA_DIRS':'}
+XDG_DATA_DIRS=${XDG_DATA_DIRS/':''/nix/store/gj2z9p3pghdyb1j706yw71q1w67iaj02-evolution-3.46.3/share/gsettings-schemas/evolution-3.46.3'':'/':'}
+XDG_DATA_DIRS='/nix/store/gj2z9p3pghdyb1j706yw71q1w67iaj02-evolution-3.46.3/share/gsettings-schemas/evolution-3.46.3'$XDG_DATA_DIRS
+XDG_DATA_DIRS=${XDG_DATA_DIRS#':'}
+XDG_DATA_DIRS=${XDG_DATA_DIRS%':'}
+export XDG_DATA_DIRS
+exec -a "$0" "/nix/store/8k5i17lr8856x7f3z9rk5m0z4ja75fgr-evolution-with-plugins/libexec/.evolution-calendar-factory-wrapped_"  "$@"
```

The process' environment (via `/proc/…/environ`) has `XDG_DATA_DIRS=/nix/…/evolution-3.46.3/share/gsettings-schemas/evolution-3.46.3` (whereas before, `gsettings-schemas/evolution-3.46.3` was only in EDS_EXTRA_PREFIXES).
Evolution doesn't crash anymore when trying to add a Task.
Thanks!
