From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Waf: refactor
Date: Wed, 09 Aug 2023 15:07:51 +0000
Message-ID: <243758.rc1288686612@nixpkgs.nixlore.dev>
In-Reply-To: <243758.rc1288535545@nixpkgs.nixlore.dev>
References: <243758@nixpkgs.nixlore.dev> <243758.rc1288535545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243758#discussion_r1288686612
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/waf.section.md b/doc/hooks/waf.section.md
> @@ -1,3 +1,36 @@
> [...]
> +
> +## Variables controlling wafHook
> +
> +### `wafPath` {#wafPath}
> +
> +Location of the `waf` tool. It defaults to `./waf`, to honor software projects that include it directly inside their source trees.
> +
> +If `wafPath` doesn't exist, then `wafHook` will copy the `waf` provided from Nixpkgs to it.

According to the hook script (and reflected by this documentation), wafPath is set to `./waf` when not set by the user. So, that suggestion would be redundant.

Further, the hook script does not try to find a "hardcoded" path, it only verifies if `wafPath` exists.

It is useful when, by any reason, the upstream-provided waf is not desired: just set `wafPath = ./nixpkgs-waf` and be happy.
