From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: remove rect-overlay -- causes desktop sharing to break without a composer
Date: Sat, 03 Oct 2020 10:35:53 +0000
Message-ID: <99279.c703082999@nixpkgs.nixlore.dev>
In-Reply-To: <99279@nixpkgs.nixlore.dev>
References: <99279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99279#issuecomment-703082999
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://microsoftteams.uservoice.com/forums/908686-bug-reports/suggestions/40805257-screen-sharing-broken-on-linux-with-1-3-00-16851) looks like the relevant upstream bug report, right? So for a proper fix we are waiting for upstream.

For the users that are running a compositor, who currently do not have this issue, this change would cause the red border not to appear when screen sharing is active?

Perhaps this could be something that could be conditionally enabled via an argument to the derivation so that the feature could be kept if it is working properly.

An altenative solution, I suppose, could be to wrap `rect-overlay` with something that detects whether a compositor is running and just exits if not.
