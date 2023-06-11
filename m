From: "Weathercold" <Weathercold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whalebird: 4.7.4 -> 5.0.7
Date: Sun, 11 Jun 2023 04:30:13 +0000
Message-ID: <237122.c1586009122@nixpkgs.nixlore.dev>
In-Reply-To: <237122@nixpkgs.nixlore.dev>
References: <237122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237122#issuecomment-1586009122
X-GitHub-Login: Weathercold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you think that's an issue on my machine due to the `--impure` flag (can't build it without that `NIXPKGS_ALLOW_INSECURE` flag since electron 21 is marked EOL), or does this break aarch64 for others too?

I don’t think the error is related to `--impure` flag. As the error happened in the build phase, my guess is that `asar` can’t find `node_modules/better-sqlite3/build/node_gyp_bins/python3` in `app.asar`’s file index. Probably an issue with upstream’s build?

Unfortunately I’m busy right now and can’t investigate in the following week.
