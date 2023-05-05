From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel/generic.nix: assert if constraints would be ignored
Date: Fri, 05 May 2023 05:54:57 +0000
Message-ID: <227999.c1535733844@nixpkgs.nixlore.dev>
In-Reply-To: <227999@nixpkgs.nixlore.dev>
References: <227999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227999#issuecomment-1535733844
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wouldn't it be better to standardize on extraStructuredConfig ?

Maybe, but that's a separate issue.  This attribute is exposed to users outside of nixpkgs, so we need to add an `assert` either way.  Unfortunately `linux-kernel` uses `...`-style arguments, so it won't catch spelling errors.

I don't particularly care which spelling is used, but silently ignoring things is strictly worse than either choice.
