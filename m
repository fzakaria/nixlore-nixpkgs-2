From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Relate import services to zfs-import.target instead of local-fs
Date: Sat, 22 Jul 2023 20:46:20 +0000
Message-ID: <227208.c1646668628@nixpkgs.nixlore.dev>
In-Reply-To: <227208@nixpkgs.nixlore.dev>
References: <227208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227208#issuecomment-1646668628
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only potential issue I see with this PR is that anyone who has `/etc/crypttab` entries dependent on zvols will have their setup break with this new ordering. Or similar with `boot.initrd.luks.devices` entries and a zvol from a pool imported in systemd stage 1.

Ah, I hadn't considered that possibility.

That seems like a hard issue to solve unless all the dependencies between LUKS devices and ZFS pools are either manually specified or somehow automatically detected, and respected.

I'm saying this since, of course, you can have a LUKS device which contains a ZFS pool, which in turn contains a ZVOL which in turn contains another LUKS device. So any kind of static ordering would not work in this situation, it does seem like it would require fine-grained dependencies instead...

I mean, I think this could work instead by either importing ZFS pools or opening LUKS devices in a fault-tolerant way and then just run these services a couple of times until everything succeeds, but that seems really hacky and error-prone...
