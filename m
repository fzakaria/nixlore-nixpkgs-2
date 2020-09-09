From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/caddy: add support for caddy v2 (take 2)
Date: Wed, 09 Sep 2020 15:44:25 +0000
Message-ID: <97217.c689647988@nixpkgs.nixlore.dev>
In-Reply-To: <97217@nixpkgs.nixlore.dev>
References: <97217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97217#issuecomment-689647988
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the following jq should do the trick: `jq -s '.[0] * {"apps": {"tls": {"automation": {"policies": (if .[0].apps.tls.automation.policies == .[1]?.apps.tls.automation.policies then .[0].apps.tls.automation.policies else (.[0].apps.tls.automation.policies + .[1]?.apps.tls.automation.policies) end)}}}}'`. I don't know jq either so there might be a better way to do it. Can you please try and let me know, so I can submit a patch?
