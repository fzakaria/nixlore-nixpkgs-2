From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Fri, 27 Aug 2021 15:22:25 +0000
Message-ID: <131618.c907282186@nixpkgs.nixlore.dev>
In-Reply-To: <131618@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#issuecomment-907282186
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andir AFAIU this is in a testable state as soon as the patch from [systemd/systemd#20514](https://github.com/systemd/systemd/issues/20514) is applied here as well, correct? A colleague and I are considering to test v249 after that if that's helpful :)
> 
> (don't get me wrong, I absolutely don't mean to rush you, just want to make sure that I correctly understand the state of this PR :))

That will unfortunately not be enough for all our tests to pass. The state of this branch is alright for everything but the confinement units AFAIK. If you don't need them now is as good as a time as anytime to test this. Hydra has build most of the tests and thus your local rebuilds shouldn't be too large.

I am also still awaiting feedback on one of my other systemd PRs that are included in this PR. I don't mind carrying it in here but it would be much better to receive some kind of upstream review. It might be missing some corner case that I am not aware of.

That linked commit fixes the first of our confinement tests but we now also have a `/run` directory in the mount namespace that shouldn't be there and I haven't dived into that yet. I've taken a week of vacation to finish this work next week. I hope by next weekend this is done.
