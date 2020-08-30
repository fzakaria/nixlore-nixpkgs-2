From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Sun, 30 Aug 2020 17:45:48 +0000
Message-ID: <91121.c683449223@nixpkgs.nixlore.dev>
In-Reply-To: <91121@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#issuecomment-683449223
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have come up with a reliable solution for waiting for the web server worker processes to be reloaded without impacting the legitimacy of the systemd reload service testing (AKA, not restarting the services entirely). It simply monitors the respective log files for the lines which indicate that the new workers are ready. I've run the test a couple times now without failure, so that should hopefully bring an end to the hit-and-miss acme tests :)

I also fixed the submodule assertions. It's a bit of a cheat right now but should be forwards compatible with any submodule support in mkRemovedOptionModule in the future.

I can't excuse the bias, but I really think this needs to be merged before the 20.09 freeze. The changes here aren't _breaking_ per se, but a good portion of people will certainly have some config updates to make (basically anyone who changed the security.acme.user option). A lot of PRs have come in over the last month to addresses issues which this PR already fixes, and I don't think we want to keep turning down PRs on the acme module pending this one being merged.
