From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: fix build on darwin
Date: Sat, 17 Dec 2022 06:31:51 +0000
Message-ID: <205243.c1356071411@nixpkgs.nixlore.dev>
In-Reply-To: <205243@nixpkgs.nixlore.dev>
References: <205243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205243#issuecomment-1356071411
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the mpd issue I tried to workround in https://github.com/NixOS/nixpkgs/pull/206426.

I'm not sure what happened with ofborg's checks on the last run though - `fluidsynth.passthru.tests on x86_64-darwin` failed, but it seems to be because of a timeout, rather than an actual error (at least, I couldn't see one from a quick look). `fluidsynth.passthru.tests on aarch64-darwin` says it's still queued, but I think the queue has been dropped since it was added, so that won't run.

Maybe we should just tell ofborg to try again.
