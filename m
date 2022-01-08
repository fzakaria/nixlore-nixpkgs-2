From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Omit `--adapter` from invocations if `null` supplied
Date: Sat, 08 Jan 2022 22:30:32 +0000
Message-ID: <153147.c1008165623@nixpkgs.nixlore.dev>
In-Reply-To: <153147@nixpkgs.nixlore.dev>
References: <153147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153147#issuecomment-1008165623
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To put it more clearly: I am suggesting that `adapter = null` and `config != null` should imply `config` is treated as JSON by Caddy.

On its own, this would simply add functionality. Changing the default adapter to `null` on top of this would break user configurations where `adapter` is not explicitly specified.

Maybe this is fine: this is an unstable branch, after all. But it would merit a mention in the release notes for 22.05 at least.
