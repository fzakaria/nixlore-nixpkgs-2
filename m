From: "piotrKantor" <piotrKantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.neovim.configure doesn't work
Date: Sun, 17 Oct 2021 21:30:16 +0000
Message-ID: <141982.c945198120@nixpkgs.nixlore.dev>
In-Reply-To: <141982@nixpkgs.nixlore.dev>
References: <141982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141982#issuecomment-945198120
X-GitHub-Login: piotrKantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I can't.
After `nix-channel --add https://nixos.org/channels/nixos-unstable nixos`
and `nixos-rebuild switch --upgrade`
I got the following error:
```
[176/177] Generating Tracker-3.0.gir with a custom commandestnationonnection.c.ost.c.olation.c.oK0.symbolscker-sparql/tracker-sparql-3.0.vapi
g-ir-scanner: link: gcc -o /build/tracker-3.2.0/build/tmp-introspectoyuysoyp/Tracker-3.0 /build/tracker-3.2.0/build/tmp-introspectoyuysoyp/Tracker-3.0.o -L. -Wl,-rpath,. -Wl,--no-as-needed -L/build/tracker-3.2.0/build/src/libtracker-sparql -Wl,-rpath,/build/tracker-3.2.0/build/src/libtracker-sparql -L./src/libtracker-sparql -L/nix/store/jhxvp950inrlkalcrpj9gy9pcg6pxc7s-glib-2.70.0/lib -Wl,-rpath,/nix/store/jhxvp950inrlkalcrpj9gy9pcg6pxc7s-glib-2.70.0/lib -L/nix/store/q8vwjmavscipv7za0cg05jq3isrbb6cm-gobject-introspection-1.70.0/lib -Wl,-rpath,/nix/store/q8vwjmavscipv7za0cg05jq3isrbb6cm-gobject-introspection-1.70.0/lib -ltracker-sparql-3.0 -ltracker-sparql-3.0 -lglib-2.0 -lgio-2.0 -lgobject-2.0 -lm -lstemmer -lgmodule-2.0 -ldl -lgirepository-1.0 -L/nix/store/jhxvp950inrlkalcrpj9gy9pcg6pxc7s-glib-2.70.0/lib -lgio-2.0 -lgobject-2.0 -Wl,--export-dynamic -lgmodule-2.0 -pthread -lglib-2.0
[177/177] Generating Tracker-3.0.typelib with a custom command
running tests
ninja: Entering directory `/build/tracker-3.2.0/build'
ninja: no work to do.
 1/33 tracker:functional / fts-functions                      OK               0.79s
 2/33 tracker:functional / group-concat                       OK               0.79s
 3/33 tracker:functional / sparql-bugs                        OK               0.79s
 4/33 tracker:functional / distance                           OK               0.79s
 5/33 tracker:functional / coalesce                           OK               0.80s
 6/33 tracker:functional / query                              OK               1.16s
 7/33 tracker:functional / graph                              OK               1.20s
 8/33 tracker:functional / ontology-rollback                  OK               0.58s
 9/33 tracker:functional / collation                          OK               0.62s
10/33 tracker:gvdb / gvdb                                     OK               0.01s
11/33 tracker:common / file-utils                             OK               0.01s
12/33 tracker:common / utils                                  OK               0.01s
13/33 tracker:data / crc32                                    OK               0.01s
14/33 tracker:functional+ipc / bus-query-cancellation         OK               0.33s
15/33 tracker:functional / notifier                           OK               0.96s
16/33 tracker:data / ontology-error                           OK               0.04s
17/33 tracker:functional / insertion                          OK               1.79s
18/33 tracker:data / sparql-blank                             OK               0.09s
19/33 tracker:data / insert-or-replace                        OK               0.26s
20/33 tracker:data / ontology-change                          OK               0.65s
21/33 tracker:functional / concurrent-query                   OK               1.33s
22/33 tracker:resource / resource                             FAIL             0.14s   killed by signal 6 SIGABRT
>>> MALLOC_PERTURB_=15 LANG=en_US.UTF8 TRACKER_LANGUAGE_STOP_WORDS_DIR=/build/tracker-3.2.0/src/libtracker-common/stop-words /build/tracker-3.2.0/build/tests/libtracker-sparql/tracker-resource-test
 ✀
stdout:
# random seed: R02S806154cb7ff28c337ff7dd47b76b2773
# Testing Tracker resource abstraction
1..6
# Start of libtracker-sparql tests
# Start of tracker-resource tests
ok 1 /libtracker-sparql/tracker-resource/get_empty
Bail out! Tracker:ERROR:../tests/libtracker-sparql/tracker-resource-test.c:61:test_resource_get_set_simple: 'tracker_resource_get_first_double (resource, "http://example.com/1") == 0.6' should be TRUE
stderr:
**
Tracker:ERROR:../tests/libtracker-sparql/tracker-resource-test.c:61:test_resource_get_set_simple: 'tracker_resource_get_first_double (resource, "http://example.com/1") == 0.6' should be TRUE


23/33 tracker:fts / fts                                       OK               0.58s
24/33 tracker:functional / cli                                OK               1.79s
25/33 tracker:functional / portal                             OK               2.08s
26/33 tracker:functional / ontology-changes                   OK               3.31s
27/33 tracker:data+slow / ontology                            OK               2.50s
28/33 tracker:data / service                                  OK               3.84s
29/33 tracker:data+slow / sparql                              OK               5.29s
30/33 tracker:sparql / sparql                                 OK               0.68s
31/33 tracker:sparql / statement                              OK               0.34s
32/33 tracker:examples / endpoint                             OK               1.29s
  0     0    0     0    0     0      0      0 --:--:--  0:00:15 --:--:--     0curl: (6) Could not resolve host: zoom.us
Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
33/33 tracker:sparql / fd                                     OK               1.84s

Summary of Failures:

22/33 tracker:resource / resource                     FAIL             0.14s   killed by signal 6 SIGABRT


Ok:                 32
Expected Fail:      0
Fail:               1
Unexpected Pass:    0
Skipped:            0
Timeout:            0

Full log written to /build/tracker-3.2.0/build/meson-logs/testlog.txt
builder for '/nix/store/d67j41d88js80c6rvk7d6fpap7ilmczd-tracker-3.2.0.drv' failed with exit code 1
cannot build derivation '/nix/store/yw942n07506d9gfkcxc2j0mz83i15j39-gtk+3-3.24.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vh65pnvg2h1rv5gcm6kbrk0y4cwbvv77-steam-usr-multi.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xv3xrn6fs6w2pyds8dh9hvwcp8vs2sg2-steam-fhs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1ivxvf5svrz2k27bgcrz0a5k1hfiwm3d-steam.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2g1vib9a53hlx3vn5qkgnlpm8c9mpvp5-steam.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3cgzmxycvp0lac5pqyrf7vnh2w6wbhd6-man-paths.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m5a0vdlvwg15a226gsxh4ppzcvi7xap3-steam_fish-completions.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jcvmmrjwm3h4isrl6k84qx95q5vcfdjf-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/23h1w4495p4wmrbfvhf00dxx67w32aq0-nixos-system-nixos-21.11pre323079.2cf9db0e3d4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/23h1w4495p4wmrbfvhf00dxx67w32aq0-nixos-system-nixos-21.11pre323079.2cf9db0e3d4.drv' failed
```
It mentions full log is being written to certain file, but it doesn't exist
```
root@nixos /h/karton [100]# bat /build/tracker-3.2.0/build/meson-logs/testlog.txt
[bat error]: '/build/tracker-3.2.0/build/meson-logs/testlog.txt': No such file or directory (os error 2)
```

As for my system info
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.60, NixOS, 21.05.2734.74d017edb67 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.2734.74d017edb67"`
 - channels(karton): `"nixos-21.05.1412.cf59fbd5396"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
