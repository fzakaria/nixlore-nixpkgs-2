From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless-ng: Fix /proc access for service
Date: Sun, 29 Aug 2021 11:29:36 +0000
Message-ID: <136092.c907775982@nixpkgs.nixlore.dev>
In-Reply-To: <136092@nixpkgs.nixlore.dev>
References: <136092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136092#issuecomment-907775982
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that would needlessly increase complexity.
The infos exposed by `/proc` are at the same level of privacy like those accessible via `BindReadOnlyPaths`, which are also available to all services, although not required by all of them. Same for `RestrictAddressFamilies` and other settings. I think it's ok to share entirely benign privileges among all services if it helps reducing implementation complexity.
