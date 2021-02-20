From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14: set knownVulnerabilities
Date: Sat, 20 Feb 2021 22:00:40 +0000
Message-ID: <113054.c782755761@nixpkgs.nixlore.dev>
In-Reply-To: <113054@nixpkgs.nixlore.dev>
References: <113054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113054#issuecomment-782755761
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like we have a very different understanding what a stable release is. My expectation as a user and goal as a developer is that, if you are on a stable branch, you do not need to adapt your configuration to changes from nixpkgs. Forcing people to change their config needs a very good reason, e.g. known vulnerable software, ideally exploited in the wild with no known fix. This isn't that.

If a compiler (and I guess standard library, I'm not a go expert) being EOLd were reason to break evaluation, large parts of nixpkgs wouldn't evaluate, even on master.
E.g. we have a whole handful of EOL `gcc` releases, we have `python2`, our default `lua` (5.2) has been EOL since 2015. And sure, just because other parts of nixpkgs have EOL components doesn't mean we shouldn't do our best to keep our `go` current and supported, and really, thank you for working on these `go` things, that is appreciated, but I also think that we definitely shouldn't break users' configs _on a stable release_, just because something goes EOL.
