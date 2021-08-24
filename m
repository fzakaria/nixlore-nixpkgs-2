From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Tue, 24 Aug 2021 09:22:58 +0000
Message-ID: <120015.r736987744@nixpkgs.nixlore.dev>
In-Reply-To: <120015@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#pullrequestreview-736987744
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this! I've had this on my backlog for a while now.

My primary concern with this big-bang migration is that we will break use-cases and only hear about it 6 months in (during the next release).

I think for a proper migration to systemd in stage1 we should

a) extract all the refactoring and land them already, basically being no-ops,
b) introduce a module system option to opt-in to systemd in stage1 to allow for early adopters. We can switch the default based on state version one release after initial support (or whatever the timeframe is).
d) Start with the minimal boot case at first & add a NixOS test for systemd in stage1 which we *must* extend with every new feature.
e) Start adding incremental support for features as we get to it / they are requested.

I am inline with your custom targets & units idea for backwards compatibility.

What do you say?

I am planning to work on this during the spring in December.
