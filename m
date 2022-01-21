From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible, nixos/plausible: Default to listen on localhost.
Date: Fri, 21 Jan 2022 20:46:19 +0000
Message-ID: <130297.c1018847306@nixpkgs.nixlore.dev>
In-Reply-To: <130297@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297#issuecomment-1018847306
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When you run a release, it first checks for an already running epmd and if it exists, connects to that.

@happysalada Ah, I see.

I think that means that there's still the race condition that the NixOS epmd is off, crashed, or being restarted, or was restarted by a human, at the time that the Plausible one gets started, so I think for production use cases it would be nice to ensure that it won't fall back to starting its own.

Upstream Plausible just merged my patch to be able to specify `127.0.0.1` as the listen host, and also made it the default: https://github.com/plausible/analytics/pull/1190

This means that with the next release, we can remove my patch from this PR.
