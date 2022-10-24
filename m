From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.47.5 -> 0.48.0
Date: Mon, 24 Oct 2022 06:03:20 +0000
Message-ID: <196304.c1288460377@nixpkgs.nixlore.dev>
In-Reply-To: <196304@nixpkgs.nixlore.dev>
References: <196304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196304#issuecomment-1288460377
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the testing and the info on how to use transcoding! I reproduced the problem as well.

According to strace, navidrome runs a command like this: `ffmpeg -i test.mp3 -map 0:0 -b:a 128k -v 0 -c:a libopus -f opus -`. That works fine when run manually.

But ffmpeg fails with SIGSYS when navidrome runs it. According to the core dump, it dies in numa_init in numactl. The strace log shows set_mempolicy as the last call before the SIGSYS: `set_mempolicy(MPOL_PREFERRED_MANY, [0x0000000000000001], 17) = 5`.

So the module's systemd system call filter is too aggressive. It's set to disallow the @resources set, which includes set_mempolicy. Removing the @resources set lets it run properly for me. Unclear if this happened in the previous version as well, and if so, why the behavior changed.

Updated the PR to fix the system call filters.
