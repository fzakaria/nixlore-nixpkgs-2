From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot freezes at Starting WPA supplicant
Date: Thu, 09 Mar 2023 04:20:15 +0000
Message-ID: <208881.c1461257271@nixpkgs.nixlore.dev>
In-Reply-To: <208881@nixpkgs.nixlore.dev>
References: <208881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208881#issuecomment-1461257271
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This recently happened to me at NixOS 23.05.20230306.a028e28, 6.1.15 kernel. I will document what I've done and the workaround for this. Maybe someone with more familiarity with Linux networking setup and/or hardware can infer. Unfortunately, I was not able to pinpoint the problem but I'll try to once I have some time.

I initially thought the problem would be related to the kernel and it just happened to affect my hardware so I updated the configuration to use Linux kernel version to 6.2. Boot still freezes.

I booted to the last good generation with Linux kernel 5.15.94 and tried to compare it with the failed boot but all of the logs from the failed boot are not flushed after a certain point so I cannot get a good look what is really happening. I tested this multiple times and all of the failed boots only have the logs up to a certain point consistently.

The next thing I tried is disabling some of the services and I thought the problem is on wpa_supplicant since it always freezes at that point. I just looked at the logs from the successful boot (which is in the good generation) and try to disable the services without disrupting the system entirely. Still the same.

At this point, I gave up and just switched to iwd which NetworkManager also supports as a backend. System successfully boots. It's using Linux kernel 6.2 and everything (and also the disabled services from before has been re-enabled).
