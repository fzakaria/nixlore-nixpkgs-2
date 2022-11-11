From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power-management: fix deadlock with post-resume.{target,service}
Date: Fri, 11 Nov 2022 20:59:46 +0000
Message-ID: <199352.c1312187448@nixpkgs.nixlore.dev>
In-Reply-To: <199352@nixpkgs.nixlore.dev>
References: <199352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199352#issuecomment-1312187448
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmh, I'm not sure we should be going with these units in the first place.

There is systemd-suspend.service, which will invoke scripts from `/usr/lib/systemd/system-sleep` with two arguments BEFORE and AFTER these sleep actions (with different parameters):

> Immediately before entering system suspend and/or hibernation systemd-suspend.service (and the other mentioned units, respectively) will run all executables in /usr/lib/systemd/system-sleep/ and pass two arguments to them. The first argument will be "pre", the second either "suspend", "hibernate", "hybrid-sleep", or "suspend-then-hibernate" depending on the chosen action. An environment variable called "SYSTEMD_SLEEP_ACTION" will be set and contain the sleep action that is processing. This is primarily helpful for "suspend-then-hibernate" where the value of the variable will be "suspend", "hibernate", or "suspend-after-failed-hibernate" in cases where hibernation has failed. Immediately after leaving system suspend and/or hibernation the same executables are run, but the first argument is now "post". All executables in this directory are executed in parallel, and execution of the action is not continued until all executables have finished.

In NixOS, we also look in `/etc/systemd/system-sleep`, see `pkgs/os-specific/linux/systemd/0014-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch`.

This module could probably drop a wrapper script that executes the various commands for resume.

I'd feel much more comfortable if we'd be using that, instead of rolling our own units, with deadlock-prone behaviour.
