From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: tries to install axios but it's not in the npmDeps causing `ENOTCACHED`
Date: Sun, 10 Sep 2023 14:24:08 +0000
Message-ID: <253879.c1712828329@nixpkgs.nixlore.dev>
In-Reply-To: <253879@nixpkgs.nixlore.dev>
References: <253879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253879#issuecomment-1712828329
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `npm pack --json --dry-run --loglevel=warn --foreground-scripts=false` does work, so I guess we'll just have to do that and will lose the logging for those scripts to derivation output

I may bug upstream to make that output go to stderr when `--json` is specified too, but I won't expect much

(side note but `npm pack --ignore-scripts` does not actually work and despite it being documented that it should be ignoring scripts, the fact that it does not is considered "working as intended" according to upstream PRs I'm finding, so 🤷🏻‍♀️)
