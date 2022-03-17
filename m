From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 does not boot with latest kernel from 21.05
Date: Thu, 17 Mar 2022 01:18:24 +0000
Message-ID: <142848.c1069804920@nixpkgs.nixlore.dev>
In-Reply-To: <142848@nixpkgs.nixlore.dev>
References: <142848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142848#issuecomment-1069804920
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, detecting when an old generation is booted is not as simple as `nix-env --list-generations`. I filed a bug and a workaround in issue #163936 .

I love that automatically booting old generations helps prevent the system from bricking itself, but there's currently no follow-through, alerting the user that something is wrong with the current generation.

Without notification of failing to boot the current generation and u-boot.bin being outside the update process, I expect this to continually crop up both for this specific kernel update and other unbootable kernel issues. This same issue has already happened before:  #97064
