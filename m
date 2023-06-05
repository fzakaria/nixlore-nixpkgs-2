From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix detection of changed template unit specializations in switch-to-configuration.pl
Date: Mon, 05 Jun 2023 22:49:08 +0000
Message-ID: <232230.c1577582061@nixpkgs.nixlore.dev>
In-Reply-To: <232230@nixpkgs.nixlore.dev>
References: <232230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232230#issuecomment-1577582061
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you also add respective test cases to `switchTest` to prevent future regressions?

I've added new test cases which I *believe* should be correct, but they currently fail because there seem to be some new `.slice` units that get generated and restarted as-well. I'm not familiar enough with the details of systemd to know whether that is to be expected (and should be added to the assertions) or whether it isn't.

Ignoring the slice units, there might be an (unrelated ?) bug hiding in `switch-to-configuration.pl` that also causes the new tests to fail. I named all unit instances in the test like `someunit@instance.service`, but the script seems to be hallucinating unit instances named `someunit@multi-user.service` and tries to start them. The affected units are exactly those instances that have `wantedBy = ["multi-user.target"]`. Since those only show up in the list of restarted units *as observed* by `get_active_units()`, I believe this is unrelated to my change. Unfortunately this is too deep into the details of systemd for me to be able to figure this out without guidance, so any pointers are highly appreciated.

Failed test output
```
(finished: must succeed: /nix/store/641lmcaylhy3qydm8682gx0rxg6c44lh-nixos-system-machine-23.05pre-git/specialisation/restart-and-reload-by-activation-script/bin/switch-to-configuration test 2>&1, in 16.32 seconds)
The haystack that will cause the following exception is:
---
stopping the following units: test.service
activating the configuration...
setting up /etc...
setting up tmpfiles
starting the following units: no-restart-service.service, reload-triggers-and-restart-by-as.service, simple-reload-service.service, simple-restart-service.service, simple-service.service, templated-no-restart-service@instance.service, templated-reload-triggers-and-restart-by-as@instance.service, templated-simple-reload-service@instance.service, templated-simple-restart-service@instance.service, templated-simple-service@instance.service
the following new units were started: no-restart-service.service, reload-triggers-and-restart-by-as.service, reload-triggers-and-restart.service, reload-triggers.service, simple-reload-service.service, simple-restart-service.service, simple-service.service, system-templated\x2dno\x2drestart\x2dservice.slice, system-templated\x2dreload\x2dtriggers.slice, system-templated\x2dreload\x2dtriggers\x2dand\x2drestart.slice, system-templated\x2dreload\x2dtriggers\x2dand\x2drestart\x2dby\x2das.slice, system-templated\x2dsimple\x2dreload\x2dservice.slice, system-templated\x2dsimple\x2drestart\x2dservice.slice, system-templated\x2dsimple\x2dservice.slice, templated-no-restart-service@instance.service, templated-reload-triggers-and-restart-by-as@instance.service, templated-reload-triggers-and-restart@multi-user.service, templated-reload-triggers@multi-user.service, templated-simple-reload-service@instance.service, templated-simple-restart-service@instance.service, templated-simple-service@instance.service

---
Test "restart and reload by activation script" failed with error: "Expected string 'the following new units were started: no-restart-service.service, reload-triggers-and-restart-by-as.service, reload-triggers-and-restart.service, reload-triggers.service, simple-reload-service.service, simple-restart-service.service, simple-service.service, templated-no-restart-service@instance.service, templated-reload-triggers-and-restart-by-as@instance.service, templated-reload-triggers-and-restart@instance.service, templated-reload-triggers@instance.service, templated-simple-reload-service@instance.service, templated-simple-restart-service@instance.service, templated-simple-service@instance.service
' was not found"
cleanup
```
Formatted version with line breaks and my annotations
```ruby
# This list contains exactly what I expected. All templated-* units are new and were restarted correctly,
# and the according test succeeded.
starting the following units:
no-restart-service.service
reload-triggers-and-restart-by-as.service
simple-reload-service.service
simple-restart-service.service
simple-service.service
templated-no-restart-service@instance.service
templated-reload-triggers-and-restart-by-as@instance.service
templated-simple-reload-service@instance.service
templated-simple-restart-service@instance.service
templated-simple-service@instance.service

# This list is different from what I expected. See comments below.
the following new units were started:
no-restart-service.service
reload-triggers-and-restart-by-as.service
reload-triggers-and-restart.service
reload-triggers.service
simple-reload-service.service
simple-restart-service.service
simple-service.service
# Are these .slice files fine? And if so, do we want to assert they are there or are they just "systemd implementation details" that we don't care about?
system-templated\x2dno\x2drestart\x2dservice.slice
system-templated\x2dreload\x2dtriggers.slice
system-templated\x2dreload\x2dtriggers\x2dand\x2drestart.slice
system-templated\x2dreload\x2dtriggers\x2dand\x2drestart\x2dby\x2das.slice
system-templated\x2dsimple\x2dreload\x2dservice.slice
system-templated\x2dsimple\x2drestart\x2dservice.slice
system-templated\x2dsimple\x2dservice.slice
templated-no-restart-service@instance.service
templated-reload-triggers-and-restart-by-as@instance.service
# #### HERE ####
# What happened here??
# Although the correct units are in the restart list above, the instance name seems to have been altered (multi-user instead of instance). The corresponding services have `wantedBy=multi-user.service`.
templated-reload-triggers-and-restart@multi-user.service
templated-reload-triggers@multi-user.service
templated-simple-reload-service@instance.service
templated-simple-restart-service@instance.service
templated-simple-service@instance.service
```
