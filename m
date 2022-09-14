From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu-beta: fix darwin build
Date: Wed, 14 Sep 2022 16:31:22 +0000
Message-ID: <190373.c1247021891@nixpkgs.nixlore.dev>
In-Reply-To: <190373@nixpkgs.nixlore.dev>
References: <190373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190373#issuecomment-1247021891
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dolphin-emu-nogui --version works and says Dolphin 5.0-16793, but I don't have any backups of my games on this machine to test and Dolphin complains about wanting at least macOS 10.14.0 (I'm on 10.13.6).

Interesting, I didn't know it only worked on newer MacOS versions. That `--version` flag seems useful for `testVersion`, I'll add that later 👍


> Could the changes from #180567 be incorporated here?
> I can't test Darwin, so I don't know how it's affected by it.



Sounds good, I'll add those changes here. Doesn't seem like it would cause any regressions. I was planning on cleaning up the derivation and updating it in a future PR, so you having done the cleanup part already saves me some time :)

> Maybe this could be also done to PrimeHack?

That definitely seems useful, although id prefer for this PRs scope to stay at just `dolphin-emu-beta`. The build process for all these branches seems fairly similar anyways, I think the best solution is having a generic derivation we pass `src` and such to for all branches. Then fixes like these automatically apply to all of them.

That'll be a bit bigger of a change though, so I think its better to do it in a followup PR.
