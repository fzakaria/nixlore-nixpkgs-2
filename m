From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] tracker: 3.0.3 -> 3.1.1
Date: Sat, 03 Apr 2021 08:16:47 +0000
Message-ID: <118365.c812833022@nixpkgs.nixlore.dev>
In-Reply-To: <118365@nixpkgs.nixlore.dev>
References: <118365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118365#issuecomment-812833022
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this PR to fix my steam issues - it gives a different error for me than before, but an error nonetheness:

```
$ $ NIXPKGS_ALLOW_UNFREE=1 nix-build -K -A steam
[...]
/nix/store/8s4qrkjjas2bk3i91il1jkcan094in60-gcc-10.2.0/lib/gcc/i686-unknown-linux-gnu/10.2.0/include/stddef.h:424: syntax error, unexpected identifier in '  __float128 __max_align_f128 __attribute__((__aligned__(__alignof(__float128))));' at '__float128'
[...]
▶ 25/32 Tracker-FATAL-ERROR: --- /build/tracker-3.1.0/tests/libtracker-data/datetime/direct-1.out       2021-03-21 18:01:57.491018000 +0000 ERROR         
25/32 tracker:data+slow / sparql                              ERROR            1.36s   killed by signal 5 SIGTRAP
>>> TRACKER_LANGUAGE_STOP_WORDS_DIR=/build/tracker-3.1.0/src/libtracker-common/stop-words LANG=en_US.UTF8 MALLOC_PERTURB_=212 /build/tracker-3.1.0/build/tests/libtracker-data/tracker-sparql-test
 ✀  
stderr:

(/build/tracker-3.1.0/build/tests/libtracker-data/tracker-sparql-test:2144): Tracker-ERROR **: 08:08:32.104: --- /build/tracker-3.1.0/tests/libtracker-data/datetime/direct-1.out       2021-03-21 18:01:57.491018000 +0000
+++ -   2021-04-03 08:08:32.103820215 +0000
@@ -1 +1 @@
-"0000-01-01T00:00:00Z" "2020-01-01T00:00:00Z"  "9999-01-01T00:00:00Z"
+"1969-12-31T23:59:59Z" "2020-01-01T00:00:00Z"  "1969-12-31T23:59:59Z"



TAP parsing error: unexpected input at line (253,)
(test program exited with status code -5)

```

Tracker gets built two times, looks like the second one is 32bit? Would that be different if I build it via my system config?

EDIT: Looks like the issue I'm seeing was introduced by https://gitlab.gnome.org/GNOME/tracker/-/merge_requests/324/commits . But I'm not sure what exactly is going on there. Maybe the `gint` they now use is not large enough in 32bit builds?
