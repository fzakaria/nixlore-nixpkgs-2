From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LXD cloud-init support is broken
Date: Mon, 04 Sep 2023 16:41:29 +0000
Message-ID: <151507.c1705526404@nixpkgs.nixlore.dev>
In-Reply-To: <151507@nixpkgs.nixlore.dev>
References: <151507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151507#issuecomment-1705526404
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never seen this problem, and have used cloud-init guests on occasion. Re-verified using the sample test in this issue

```
─❯ lxc launch ubuntu: bonk:x --config=user.user-data="$(cat config.yml)"
Creating x
                                            
The instance you are starting doesn't have any network attached to it.
  To create a new network, use: lxc network create
  To attach a network to an instance, use: lxc network attach

Starting x

─❯ lxc exec bonk:x stat /run/cloud-config-did-run
  File: /run/cloud-config-did-run
  Size: 0         	Blocks: 0          IO Block: 4096   regular empty file
Device: 6eh/110d	Inode: 370         Links: 1
Access: (0644/-rw-r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2023-09-04 16:39:24.971858943 +0000
Modify: 2023-09-04 16:39:24.971858943 +0000
Change: 2023-09-04 16:39:24.971858943 +0000
 Birth: 2023-09-04 16:39:24.971858943 +0000
```

Closing. Please re-open if you can reproduce on unstable.
