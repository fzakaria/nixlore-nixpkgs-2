From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchhelfHook: call addToDepCache recursive
Date: Wed, 03 Nov 2021 23:46:59 +0000
Message-ID: <144270.c960299794@nixpkgs.nixlore.dev>
In-Reply-To: <144270@nixpkgs.nixlore.dev>
References: <144270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144270#issuecomment-960299794
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> these should not be used to satisfy dependencies,

@milahu: Yep, this is the reason why I didn't make it recursive in the first place.

I'm also not quite sure whether it makes sense to have an option to switch on recursion. Do you have any data on how often this happens?

Because if it is only a corner-case, I'd rather use `addAutoPatchelfSearchPath` in the affected packages instead.
