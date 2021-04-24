From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.angr: don't override unicorn
Date: Sat, 24 Apr 2021 05:55:33 +0000
Message-ID: <120113.c826040400@nixpkgs.nixlore.dev>
In-Reply-To: <120113@nixpkgs.nixlore.dev>
References: <120113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120113#issuecomment-826040400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would argue that anyone willing to use angr should do the override themselves. It should not be part of nixpkgs.
If we allow exceptions now, the number of overrides within pythonPackages will just keep increasing, breaking the entire package set and making it unmaintainable.

... which will cause the downfall of nixpkgs, linux and the entirety of unix.

Jokes aside. A package shouldn't require an overlay to be in a basic functional state. If it does we either need to fix it or it can be remove entirely. Collecting half broken packages that are not working except if you add this or that overlay just collects dust.

There are already 5 or so packages who do this exact thing and python packages is totally fine. As long as we are not doing it with core packages it will most likely not cause any harm. Also nix will detect if we have two different versions of the same library and it will be pretty easy to find the RC in the tree.

We just need to be careful to not introduce it except if it is totally necessary and keep an eye out for this while reviewing because people will always come up with creative ways to get around nix mechanics.
