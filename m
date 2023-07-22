From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Relate import services to zfs-import.target instead of local-fs
Date: Sat, 22 Jul 2023 21:15:06 +0000
Message-ID: <227208.c1646673041@nixpkgs.nixlore.dev>
In-Reply-To: <227208@nixpkgs.nixlore.dev>
References: <227208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227208#issuecomment-1646673041
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm saying this since, of course, you can have a LUKS device which contains a ZFS pool, which in turn contains a ZVOL which in turn contains another LUKS device. So any kind of static ordering would not work in this situation, it does seem like it would require fine-grained dependencies instead...

By the way, this is not just a theoretical issue, I just remembered that I do have exactly such a configuration on one of my systems for legitimate reasons...

That said, in my case the LUKS device inside the ZVOL is not supposed to get opened/unlocked during boot, so I wouldn't experience this problem.
