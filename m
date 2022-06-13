From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use an assertion for the existence check
Date: Mon, 13 Jun 2022 11:58:53 +0000
Message-ID: <177336.c1153825859@nixpkgs.nixlore.dev>
In-Reply-To: <177336@nixpkgs.nixlore.dev>
References: <177336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177336#issuecomment-1153825859
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that this change basically introduces an IFD (need to build the wrapper's source at eval time), which is disallowed by `nix-env -q`. I'm surprised that the eval checks didn't catch it though.

It would be nice to have proper "build-time assertions", but for now I don't see how to implement this better than with the `system.extraDependencies` hack.
