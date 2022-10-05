From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable oomd
Date: Wed, 05 Oct 2022 09:49:13 +0000
Message-ID: <169613.c1268205816@nixpkgs.nixlore.dev>
In-Reply-To: <169613@nixpkgs.nixlore.dev>
References: <169613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169613#issuecomment-1268205816
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. https://fedoraproject.org/wiki/QA:Testcase_Swap_Based_Killing does also just tail from /dev/zero.

> The output of systemctl --user status systoomd_swap_test should say the unit is killed. The kill can be racy so you may or may not see "systemd-oomd killed <...> process(es) in this unit". But if you see that message and also mention of "oom-kill" (which means the kernel OOM killer also kicked in) please note that in the comments/results. Otherwise, if it was a systemd-oomd only kill there will be no mention of "oom-kill".

Feedback is at https://pagure.io/fedora-qa/issue/662#comment-720602, and https://testdays.fedoraproject.org/events/105. Some people mention kernel oom-kill has been triggered before oomd.

---

I looked through the Fedora defaults, https://src.fedoraproject.org/rpms/systemd/pull-request/58#request_diff sets `DefaultMemoryPressureDurationSec=20s`. We don't set this at all, and according to [oomd.conf(5)](https://systemd.network/oomd.conf.html#), it defaults to 30 seconds.

I doubt it takes us more than 30 seconds to fill swap by trying to read the end of /dev/zero. Maybe we should set this to the minimum (1 second) in the unit test? But it might still be too fast?

We could try doing something like https://fedoraproject.org/wiki/QA:Testcase_Memory_Pressure_Based_Killing instead?
