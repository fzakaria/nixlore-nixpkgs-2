From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/sway: Add cap_sys_nice by default
Date: Sun, 08 Jan 2023 19:12:50 +0000
Message-ID: <207842.c1374906499@nixpkgs.nixlore.dev>
In-Reply-To: <207842@nixpkgs.nixlore.dev>
References: <207842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207842#issuecomment-1374906499
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My complaints:

1 This breaks steam (and other bwrap apps):
```
›steam
bwrap: Unexpected capabilities but not setuid, old file caps config?
```
This is due https://github.com/NixOS/nixpkgs/pull/203221#discussion_r1057146346

2 This adds unnecessary logic to the wrapper, when you can just add it like this:
```nix
security.wrappers.sway = {
  program = "sway";
  source = "${pkgs.sway-unwrapped}/bin/sway";
  capabilities = "cap_sys_nice+ep";
  owner = "root";
  group = "root";
};
```
This would also add perms to the wrapper, and using path `${pkgs.sway}/bin/sway` for user configs wouldn't work, but i don't think it matters (maybe it would matter if it didn't apply caps for child processes).

3 This isn't necessary at all, sway already gets round robin scheduling for me:
```
›ps -e -o s,pid,cls,pri,cmd | rg RR
S     716  RR  41 sway
S    3790  TS  19 rg RR
```
It seems to do that if you have correct `rtprio` login limits set, which i do for realtime audio applications.

In another words, this works (and doesn't break steam):
```nix
security.pam.loginLimits = [
  { domain = "@users"; item = "rtprio"; type = "-"; value = 95; }
];
```
Any value above 0 is ok here as sway requests 1.
Not sure if this is ok to set by default. 

EDIT:
Maybe it would also be possible to make some wrapper that requests correct priority using rtkit instead of changing rlimits. Same as described in the https://github.com/swaywm/sway/pull/6992

EDIT2:
Actually tried it, and it seems using rtkit wrapper won't work, it forces you to use rttime limit, which is limited by default to 200ms max, and that is too low, sway may be killed as it cant fit in the limit.
Maybe it would work if one could patch sway itself, because starting is the slowest part, and it isn't realtime at all.

Anyways here is a simple bash wrapper that you can test (you should have rtkit enabled):
```bash
#!/usr/bin/env bash

set -e

INTERFACE=(org.freedesktop.RealtimeKit1 /org/freedesktop/RealtimeKit1 org.freedesktop.RealtimeKit1)

RTTIME="$(busctl get-property "${INTERFACE[@]}" RTTimeUSecMax | cut -d ' ' -f 2)"
RTPRIO=1

prlimit --rttime="$RTTIME" --pid="$$"

busctl call "${INTERFACE[@]}" MakeThreadRealtimeWithPID ttu "$$" "$$" "$RTPRIO"

exec sway
```
