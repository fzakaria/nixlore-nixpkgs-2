From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.gi-webkit2: Fix build
Date: Tue, 30 Jun 2020 02:17:39 +0000
Message-ID: <91755.c651478994@nixpkgs.nixlore.dev>
In-Reply-To: <91755@nixpkgs.nixlore.dev>
References: <91755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91755#issuecomment-651478994
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that it might be a problem that you cannot override the assert, but I can‘t think of a situation where the assert would fail without that being intended.

Yeah, that's sort of the conclusion I came to as well.  In the example in this PR here, whether you overrode haskell-gi-base to an older or newer version, or you overrode gi-javascriptcore to an older or newer version, I couldn't come up with a time when you would accidentally trigger the alert.

(Although I do think that we should provide a separate `doJailbreakFor`-like function, since most people would probably pass `self.haskell-gi-base` to the assert, instead of the correct `super.haskell-gi-base`.)

> I am not a big fan of the stringly typed "older" in there, but yeah, that might be a good idea.

Ah, yeah, I completely agree.

---------------------------------

Ping @peti to see how he feels about this.
