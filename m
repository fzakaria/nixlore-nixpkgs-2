From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible, nixos/plausible: Default to listen on localhost.
Date: Fri, 10 Nov 2023 14:34:06 +0000
Message-ID: <130297.c1805851333@nixpkgs.nixlore.dev>
In-Reply-To: <130297@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297#issuecomment-1805851333
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius @softinio @happysalada I'm now revisiting this PR. I'll rebase it to NixOS 23.05, if I can within the next couple hours.

Let me know if you discovered any new info on this topic.

My plan is this:

* Remove my upstream-merged the patch of course (easy)
* Keep `listenAddress` as is, so NixOS module users that want their Plausible on non-`127.0.0.1` can configure it so.
* Entirely remove the `erlang` configuration I added, and unconditionally configure `RELEASE_DISTRIBUTION = "none";` (which is the default in the PR so far).
  * This is based on the upstream statement that Plausible does not use any of Erlang's distributed features, and does not plan to: https://github.com/plausible/analytics/pull/1190#issuecomment-1018820934
  * So there isn't a point in making it configurable in NixOS.
  * This also trivially removes the topic of shared EMPD (see https://github.com/NixOS/nixpkgs/pull/130297#issuecomment-1019433771).
