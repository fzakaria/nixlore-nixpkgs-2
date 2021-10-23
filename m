From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: do not allow underscores in hostname
Date: Sat, 23 Oct 2021 08:22:14 +0000
Message-ID: <138978.c950116085@nixpkgs.nixlore.dev>
In-Reply-To: <138978@nixpkgs.nixlore.dev>
References: <138978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138978#issuecomment-950116085
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also in favor of not allowing underscore in hostname. For people having `_` in their hostname, the migration should be easy since they should not have to update domain name (because `_` is not allowed in domain name).

I think we could
- replace `_` by `-` in all tests hostnames
- the test driver could then replace `-` by `_` to expose valid Python identifiers (this transformation is also done by the argparse library, so we can consider this is a common Python transformation).

WDYT?
