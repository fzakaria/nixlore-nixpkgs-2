From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Tue, 15 Aug 2023 03:18:07 +0000
Message-ID: <249243.c1678369130@nixpkgs.nixlore.dev>
In-Reply-To: <249243@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#issuecomment-1678369130
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I found another bug: cleverly defined options such as `programs.firefox.nativeMessagingHosts.ff2mpv`and `services.thanos.query.query.max-concurrent` from dynamically generated modules have a null location. This is kind of reasonable; but what should the API actually do here?

I think the most *useful* thing to do is to just use the old file name as a fallback and either: `{file = "blah.nix"; line = 1; column = 1;}`, or `{file = "blah.nix"; line = null; column = null;}`. Thoughts on which one is a better idea?
