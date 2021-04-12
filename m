From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network: allow configuring tempaddr for undeclared interfaces
Date: Mon, 12 Apr 2021 12:06:38 +0000
Message-ID: <118037.c817755233@nixpkgs.nixlore.dev>
In-Reply-To: <118037@nixpkgs.nixlore.dev>
References: <118037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118037#issuecomment-817755233
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ this suffers from a race condition (which was previously already present however): the global setting from `networking.ipv6PrivacyExtensions` may be applied more slowly than the local one from `networking.interfaces.*.useTempAddress`, overriding it. I will write a test to try and reproduce this issue.
