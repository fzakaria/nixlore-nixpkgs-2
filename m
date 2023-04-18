From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nftables: add checkRuleset option
Date: Tue, 18 Apr 2023 15:58:47 +0000
Message-ID: <216531.c1513419420@nixpkgs.nixlore.dev>
In-Reply-To: <216531@nixpkgs.nixlore.dev>
References: <216531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216531#issuecomment-1513419420
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately this breaks configs that use `iif` and `oif` for non-`lo` interfaces. substituting to [io]ifname fixes that (eg `sed -Ee 's/([[:space:]])?([io]if)([[:space:]])/\1\2name\3/g' -i ruleset.conf`). @mweinelt has said that [io]if shouldn't be used in general and [io]ifname should be preferred (and we agree with that), but there are legitimate uses for them. not sure how to make this less of a pain for other users of these matchers without confusing everyone else :thinking:
