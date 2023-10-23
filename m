From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Mon, 23 Oct 2023 00:46:59 +0000
Message-ID: <257229.c1774259165@nixpkgs.nixlore.dev>
In-Reply-To: <257229@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#issuecomment-1774259165
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't mean to derail the discussion here, but:

One way to dodge the bikeshedding would be to add an `--option log-filter` to `nix`.  Whatever you set that option to is run in a separate sandbox; it receives the builder's stdout/stderr, and its stdout/stderr is what is written to the logfile.

The important point here is that you can change `--option log-filter` freely without affecting purity, since it has no way to influence the outpath resulting from the build.

Once that's in place, we can log as much as we want from `setup.sh`, and people who don't like the extra logging (or Hydra where excessive logs are a problem) can just filter it.  The bikeshedding discussions would be moved to the default logger, which can be changed **without a mass-rebuild**.
