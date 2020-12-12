From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: allow disabling common-config
Date: Sat, 12 Dec 2020 22:20:37 +0000
Message-ID: <106756.c743913274@nixpkgs.nixlore.dev>
In-Reply-To: <106756@nixpkgs.nixlore.dev>
References: <106756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106756#issuecomment-743913274
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With your approach:
- Merging behaviour can be obtained by setting `extraStructuredConfig = lib.mkDefault { SOME_OPTION = yes; }`
- Setting `extraStructuredConfig` without `mkDefault` will completely disable common-config. This runs a bit counter to my interpretation of "extra" config.

With my approach:
- Merging behaviour remains default
- Individual settings from common-config can be overridden with mkForce, as in `extraStructuredConfig = { SOME_OPTION = lib.mkForce yes; }`
- All of common-config can be disabled using `useCommonConfig = false;`

…
and I just noticed that without any changes, one can already override all of common-config using `extraStructuredConfig = lib.mkForce {…}`…

IMHO your approach is very likely to result in surprises: setting `extraStructuredConfig` for just one option will suddenly disable a bunch of others.
