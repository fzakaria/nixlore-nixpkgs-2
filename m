From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-python-libraries: add github fetcher
Date: Mon, 05 Oct 2020 18:04:25 +0000
Message-ID: <99635.c703795710@nixpkgs.nixlore.dev>
In-Reply-To: <99635@nixpkgs.nixlore.dev>
References: <99635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99635#issuecomment-703795710
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, had to pass `--unpack` to the prefetcher, as `fetchFromGitHub` unpacks the tar.gz into a "source" directory.

The other option would be to change the sha into a known "bad" sha, and then see what nix-build complains about. This would be resilient to people passing "name" to `fetchFromGitHub` as well, but that's not a very common practice at all
