From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Thu, 11 May 2023 18:41:15 +0000
Message-ID: <229770.c1544502542@nixpkgs.nixlore.dev>
In-Reply-To: <229770@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#issuecomment-1544502542
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hacker1024 Oooh right, I see what you mean now! We'd still need something like the setup hooks in the builder, but it's not really _necessary_ to expose them as separate packages (rather then just defining them in `setupHooks` or override the phases for the builder).

I don't think it really hurts to have more flexibility though! I agree it would be better to break up a multi-language project that uses dart into separate derivations, but giving these names isn't really adding much more complexity (and we already do this for a bunch of builders like rust + cargo).
