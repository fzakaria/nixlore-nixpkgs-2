From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbpf: Use kernel sources instead of mirror
Date: Thu, 09 Jun 2022 21:39:46 +0000
Message-ID: <175622.c1151650600@nixpkgs.nixlore.dev>
In-Reply-To: <175622@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622#issuecomment-1151650600
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for libbpf 0.8.0 we just need to change the libelf dependency to elfutils (I guess these are only compatible up to a point and linux kernel historically uses elfutils, it probably wasn't done on purpose)

I'd push the update but we have too many bpf related PRs open at the moment:
https://github.com/NixOS/nixpkgs/pull/176162
https://github.com/NixOS/nixpkgs/pull/175467
https://github.com/NixOS/nixpkgs/pull/176158
https://github.com/NixOS/nixpkgs/pull/176370

... Oh sod it I guess I don't have to care, it looks like they've done a good work with deprecation warnings without actually breaking anything obvious (bcc/bpftrace works); I've added libbpf update to #175467
