From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Wed, 13 Sep 2023 22:02:36 +0000
Message-ID: <252348.c1718374800@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1718374800
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After rebasing, I am able to get in stage1 for bcachefsSimple but than it crashes a bit later. Still I have the feeling if we merge this it will result unbootable systems. bcachefs now was added to linux-next. Maybe we can soonish see a linux_testing update that actually has bcachefs...

I agree, we shouldn't merge this yet. While I can't rule out it's not just a problem with the VM environment, since this works on my hardware, I don't think it's safe to merge.
What's interesting is if it's because it's a root filesystem, and the `bcachefsMulti` test and my own config works, we can evaluate that the problem is related to some code path in bcachefs where we only have a single root system and not  a multi-device root.
