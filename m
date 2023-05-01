From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Mon, 01 May 2023 12:17:22 +0000
Message-ID: <218020.r1407551653@nixpkgs.nixlore.dev>
In-Reply-To: <218020@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#pullrequestreview-1407551653
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My (forgejo nixpkgs maintainer, nixos/gitea and nixos/tests/gitea contributor) concerns about this PR still stand.

I do not like how this adds lots of complexity and does things that are not supported by upstream.
Specifically, statically serving `/avatars/` and `/repo-avatars/` is not supported, and deemed to break or imply unseen issues in the future.

Enabling `STATIC_URL_PREFIX`, the one thing that's actually officially supported, is a nice idea, especially since it's using the pre-compressed assets added in #218171.
But I do not see how this adds any measurable speed improvements in day-to-day usage.
Those static assets, no matter if pre-compressed or not, are already cached perfectly by your browser.
Furthermore, those are not the things that delay your real-life browsing experience.
They aren't the things that are slow -- dynamic pages, API calls and whatnot; everything that can't be statically served nor cached, are, however.

As mentioned in https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1125776470, even big instances, namely https://gitea.com and https://codeberg.org, those where one would expect extremely fine-tuned configurations, seeking every possible optimization, don't use that feature.
As far as I am aware, `STATIC_URL_PREFIX` has been explicitly added for https://gitea.com (back in 2019), in an attempt to improve performance.
Which is quite telling, IMHO, considering they aren't using it anymore.

Also, I did not manage to find any benchmarks (comparing with/without `STATIC_URL_PREFIX`), backing up the claim that this is, in fact, measurably faster.
I've seen things like that, where one would expect speed improvements, not make a difference at all, or even completely backfire.

But this would, at the very least, add the pre-compressed assets added in #218171. Which is, from a technical standpoint, cool, I guess?

All in all, I feel like the only thing all this actually adds is an unreasonable amount of maintenance burden.
At the very least, the simple setup from https://docs.gitea.io/en-us/administration/reverse-proxies/#nginx should be preferred.

Something that someone has to look after every single update.
Something not supported by upstream and very edge-case-y that hasn't even a VM test.

Especially that `/avatars/` and `/repo-avatars/` thingy gets a big NO-NO from me.
The `STATIC_URL_PREFIX` thingy is debatable.

I will not approve this PR in its current state.

But considering that @Ma27 reacted with a thumbs-up (:+1:) to https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1131944810, I can only assume I am the only one with those concerns.

I am also not keen of the idea of adding nginx/caddy/whatever options to every nixos service in nixpkgs in general.

---

This PR also makes changes to the `systemd.services.gitea.serviceConfig`'s `SystemCallFilter`.
Something that has to be handled with extreme caution, as an overly aggressive `SystemCallFilter` had to be fixed in the past (#219073).
The VM tests seem to run build locally, though? (Spoiler: They also did pre #219073)

And I would probably argue that the change to `RuntimeDirectoryMode` should be considered a breaking change and has to be handled as such.
It will break current any deployments using `services.gitea.settings.server.PROTOCOL = "http+unix"` (`services.gitea.enableUnixSocket` on 22.11) not sharing the group with the `gitea` user.
Especially considering that there is the far better suited [`server.UNIX_SOCKET_PERMISSION`](https://docs.gitea.io/en-us/administration/config-cheat-sheet/#server-server) (default: `666`) option.
Plus, users of new setups will likely be confused why their `services.gitea.configureNginx = false` unix reverse-proxy won't work (either diy nginx config, or something else entirely like Caddy).

Not a fan of this PR.
