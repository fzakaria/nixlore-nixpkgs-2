From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [pre-RFC] maintainer-list: add raitobezarius supportedArchitecture
Date: Thu, 24 Aug 2023 10:24:36 +0000
Message-ID: <251008.c1691418133@nixpkgs.nixlore.dev>
In-Reply-To: <251008@nixpkgs.nixlore.dev>
References: <251008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251008#issuecomment-1691418133
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like the general idea! Though just adding such entries doesn't really do very much, it needs to come with something that actually uses them. For example if we had email notifications working for broken Hydra builds this would interact really nicely with this. Other than that, how are you thinking of using this?

Actually, even the existence of those entries can go quite far to inform maintainers to what to expect from other fellow maintainers, without any automation. Plus, step one, is getting the metadata right before writing any automation, IMHO.

This is a classical problem in nixpkgs contribution when someone is blocked on a PR because they do not have Darwin machines, and they cannot fix the problem at hand that CI says "this is broken", sometimes, this can also end up being a rabbit hole in Darwin internals because someone does not know how to fix it.

To give a clear example, I do not expect any x86_64-linux maintainer to know a fair deal about how macOS frameworks work, though, sometimes when there is a breakage, you have to fix it using that knowledge.

Moving forward, as a release manager, I need to be able to understand if I can rely on someone to fix something for a specific supported architecture, sometimes, it is not possible to find a Darwin or aarch64 maintainer for something, this field would help me to ping the right people.

Moving forward again, OfBorg can eat this metadata, nix-eval-jobs can eat this metadata, this can help to detect brittleness when it comes to maintenance, etc. For ZHF, this can further improve the list generation of maintainers to avoid listing people who **won't** be able to produce any effort towards a specific architecture breakage.
