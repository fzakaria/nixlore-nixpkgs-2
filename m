From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix the problem of forgotten `runHook {pre,post}*` calls
Date: Thu, 12 Jan 2023 21:21:27 +0000
Message-ID: <175605.c1381007025@nixpkgs.nixlore.dev>
In-Reply-To: <175605@nixpkgs.nixlore.dev>
References: <175605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175605#issuecomment-1381007025
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of introducing new attributes, could we make `runHook X` idempotent and always run pre/post hooks before and after phases, even if they're overriden?

I fear that having `buildCommands` will just lead to a different type of nagging ("remember to use `buildCommands`" instead of "remember to use `runHooks`").
