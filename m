From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibcLocales: Fix build for duplicates in locales list
Date: Wed, 22 Sep 2021 21:49:01 +0000
Message-ID: <138955.c925355197@nixpkgs.nixlore.dev>
In-Reply-To: <138955@nixpkgs.nixlore.dev>
References: <138955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138955#issuecomment-925355197
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I think this solution is a bit better since it fixes the problem directly where the uniqueness of the list is required (for the `comm` command). And if we only fixed it on the NixOS module level, you could still get the error if you are using `pkgs.glibcLocales` directly.

For the future I think we should definitely have a `types.set` or similar for NixOS modules, because there's many such situations where it's really a set that we want, not a list.
