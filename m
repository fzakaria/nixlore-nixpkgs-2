From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/strings: optimise hasInfix function
Date: Sun, 24 Apr 2022 12:35:14 +0000
Message-ID: <168175.c1107832451@nixpkgs.nixlore.dev>
In-Reply-To: <168175@nixpkgs.nixlore.dev>
References: <168175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168175#issuecomment-1107832451
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you “show-trace” to help pinpoint the cause? I’d suspect this is when calling hasInfix on a derivation. Perhaps it used to be coerced during the equality check?

And we should verify if https://github.com/NixOS/nixpkgs/blob/95af2245a32f8e1310ad4e3bf50b76d86ddbbc0a/pkgs/development/interpreters/python/default.nix#L102 is an issue. (Not around a computer at the moment.)
