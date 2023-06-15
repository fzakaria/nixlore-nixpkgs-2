From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Thu, 15 Jun 2023 14:29:50 +0000
Message-ID: <236295.c1593179420@nixpkgs.nixlore.dev>
In-Reply-To: <236295@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#issuecomment-1593179420
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the default postgres configuration doesn't require authentication for a socket connection

This isn't accurate, it uses [peer authentication](https://www.postgresql.org/docs/current/auth-peer.html).

---

I didn't change `database.createLocally` to account for `database.uri` for three reasons:

1. I find it overbearing
2. Personally I wasn't using it, see above
3. You'd need to parse the relevant information out of the URI

My recommendation is to not use `database.createLocally` and just write that part yourself.

---

> What I'd take a look at is why it doesn't work when the database.uri is not defined, shouldn't it default to the same thing when using `database.createLocally = true`?

Again this is due to https://github.com/LemmyNet/lemmy/issues/2945, the default of the NixOS module is to use the configuration file, which doesn't support using the unix domain socket. Can't really change the defaults *and* backport, that would be likely to break someone's setup.
