From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: allow system resolvconf implementation if available
Date: Tue, 23 Nov 2021 00:57:20 +0000
Message-ID: <139530.c976060339@nixpkgs.nixlore.dev>
In-Reply-To: <139530@nixpkgs.nixlore.dev>
References: <139530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139530#issuecomment-976060339
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this patch has the right idea, but it absolutely needs to be coordinated with (or done after) a change in NixOS to the `wg-quick` service (and possibly others?) to get the right `resolvconf` in PATH depending on whether the resolved module is enabled.

Additionally, some tests to catch this issue would have been nice. Perhaps adding `dns` entries to the `wg-quick` test, and testing with both openresolv and resolved.
