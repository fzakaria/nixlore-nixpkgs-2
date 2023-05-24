From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flyctl hangs on startup when run under github-runner
Date: Wed, 24 May 2023 19:36:09 +0000
Message-ID: <233821.c1561822061@nixpkgs.nixlore.dev>
In-Reply-To: <233821@nixpkgs.nixlore.dev>
References: <233821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233821#issuecomment-1561822061
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to mention that this also fails with the latest released version of flyctl, 0.1.12: https://github.com/antifuchs/nixpkgs-bug-repro-flyctl/commit/a3eb32abc5d6fb8c04c2d08c5abe7e09d8f5e581 - invoking the `#latest` flake app also hangs indefinitely, without output. My next suspicion would be that it's maybe related to the version of the golang compiler used to build it (in combination with resource limits in place, maybe?), but I haven't been able to replicate this at all using a systemd-run invocation with the given service options in place.
