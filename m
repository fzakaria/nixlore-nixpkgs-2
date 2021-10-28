From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Thu, 28 Oct 2021 18:46:37 +0000
Message-ID: <140890.c954107784@nixpkgs.nixlore.dev>
In-Reply-To: <140890@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#issuecomment-954107784
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for you further analysis @jian-lin !

I guess the basic periodic retry shouldn't cause significant system load unless there is a really large number of peers with dynamic IPs, but something smarter might be nicer (e.g. exponential backoff or when network connectivity is restored, as you suggested). We should be sure that such "smartness" doesn't introduce a new edge case where we accidentally fail to retry, though.
