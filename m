From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfirewalled Elixir services potentially vulnerable to RCE due to surprising shell scripts
Date: Fri, 16 Jul 2021 00:51:48 +0000
Message-ID: <130244.c881099767@nixpkgs.nixlore.dev>
In-Reply-To: <130244@nixpkgs.nixlore.dev>
References: <130244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130244#issuecomment-881099767
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to me a good solution would be to enable upstream applications to read the release cookie from a file.

This capability already exists for all Elixir Mix apps, in the code I quoted:

```sh
RELEASE_COOKIE="${RELEASE_COOKIE:-"$(cat "$RELEASE_ROOT/releases/COOKIE")"}"
```

This allows passing in the cookie as an environment variable `RELEASE_COOKIE`, which you could set based on a the contents of a file, e.g. using systemd's `EnvironmentFile` functionality.

I don't think that is (or should be) Plausible-specifiic.

> We could potentially force people to set a `RELEASE_COOKIE`

I wouldn't do that universally, because as described in the other issue https://github.com/NixOS/nixpkgs/pull/130297#issuecomment-881066229:

Most people will just want to run Elixir apps single-machine, instead of on a multi-node Erlang cluster, so I think making it listen to localhost, and not bothering them with Erlang cluster cookies, is likely the better default in any case.

It would be good however to force people to set their own `RELEASE_COOKIE` if the NixOS modules notice that Erlang is _not_ configured to listen to `127.0.0.1` only, that is, when multi-node Erlang is actually used.

> Regarding configuring the listening address, I'm not sure how easy that will be.

It turned out to not be so difficult, see comment https://github.com/NixOS/nixpkgs/issues/130244#issuecomment-880916306 above (I only read your comment after I posted that).
