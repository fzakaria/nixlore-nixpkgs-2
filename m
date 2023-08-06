From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {libbsd,libmd}: update
Date: Sun, 06 Aug 2023 05:37:24 +0000
Message-ID: <247082.c1666727382@nixpkgs.nixlore.dev>
In-Reply-To: <247082@nixpkgs.nixlore.dev>
References: <247082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247082#issuecomment-1666727382
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much!

It's interesting to look at these. Ignoring the packages that are already failing to build on Hydra regardless, I couldn't find any failure that was clearly related to libsd. For the Ceph packages the C compiler got killed and that broke the build (maybe OOM killer / some system load issue?), the QEMU log is empty, the diffoscope failure is some weird encoding issue, and the Hydra one is some database issue.

I don't understand why the latter two happened for you but not on Hydra, but it's hard for me to imagine how this bump would be the cause of any of them. The vast majority of libbsd changes since the last release have been build system tweaks and portability changes for non-Linux platforms, and notably it seems like none of the "new" failures occur on both platforms, so I think that hopefully this might not cause any actual regressions?

I've retargeted this for staging and pushed a cleaner fix for the `progname.c` issue that I've also sent upstream. If the same failures @adamcstephens ran into reoccur on Hydra, I'm happy to look into them, but I think this should be good to merge. Hopefully I won't have to eat my words there!
