From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Relate import services to zfs-import.target instead of local-fs
Date: Fri, 21 Jul 2023 23:58:10 +0000
Message-ID: <227208.c1646344956@nixpkgs.nixlore.dev>
In-Reply-To: <227208@nixpkgs.nixlore.dev>
References: <227208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227208#issuecomment-1646344956
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initially I wasn't sure about removing the `local-fs.target` dependency/ordering, but after looking into it more deeply, it makes sense to me and I don't think it should cause any major issues.

I've tested this on 3 systems, each with one ZFS root pool and one ZFS boot pool, two of which having both pools encrypted with LUKS, and all of them seem to have booted fine at least once.

None of these 3 systems are running systemd in initrd, though. I tried enabling that option on one of my systems but it became unusable due to #244737.

Perhaps it should be mentioned that this PR fixes issues when using both ZFS and systemd in initrd, which helps solving issue #74281, so I hope this gets merged soon.

Thanks!
