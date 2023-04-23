From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Sun, 23 Apr 2023 10:32:59 +0000
Message-ID: <207758.c1519027345@nixpkgs.nixlore.dev>
In-Reply-To: <207758@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#issuecomment-1519027345
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is great. For me the conflict between `networking.nftables.rulesetFile` and the firewall is disturbing.

Considering the reload issue, can I assume that `ensureDeletions` _always_ run before `rulesScript`? 
If yes, we can make a single script that first ensure deletions, then run the rule script.
