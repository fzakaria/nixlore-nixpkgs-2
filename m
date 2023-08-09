From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Waf: refactor
Date: Wed, 09 Aug 2023 11:38:01 +0000
Message-ID: <243758.c1671164289@nixpkgs.nixlore.dev>
In-Reply-To: <243758@nixpkgs.nixlore.dev>
References: <243758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243758#issuecomment-1671164289
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. using a separate attribute allows opting between the pure `waf` experience and a more batteries-included `wafHook`
2. many projects that use waf include a copy of waf inside their sources. To honor this, the hook verifies if the upstream source already included this, obviating the compilation of waf.
3. about cross compilation, I believe it needs some extra tooling, maybe a module. However I have found only wtools (https://github.com/NixOS/nixpkgs/issues/248127)
