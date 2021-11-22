From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openssh: clarify authorizedKeys warning for NixOps
Date: Mon, 22 Nov 2021 14:46:08 +0000
Message-ID: <123642.c975601775@nixpkgs.nixlore.dev>
In-Reply-To: <123642@nixpkgs.nixlore.dev>
References: <123642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123642#issuecomment-975601775
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any obvious evidence that NixOps would even behave this way. I've checked 1.7 and master, but neither seem to use something like `lib.mkDefault` in their `keys` definition that would cause this problem.
When the priorities are the same (no mix of `mkDefault` and regular defs for example) the lists will be combined.

Of course, me reading code doesn't prove much. This needs testing.
