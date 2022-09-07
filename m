From: "DGollings" <DGollings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 07 Sep 2022 09:10:30 +0000
Message-ID: <184511.c1239121859@nixpkgs.nixlore.dev>
In-Reply-To: <184511@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#issuecomment-1239121859
X-GitHub-Login: DGollings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but would it not make sense to split this into two files?
> 
> Fair point actually. Is the Node version of Playwright something else that the driver bundle we need? If so, it might be worth it to make three packages: `pythonPackages.playwright`, `nodePackages.playwright` and `playwright-common`.
> 
> Nevertheless, you can use `pythonPackages.playwright.browsers` when using the Node version as well.

I don't think we need three files/packages as far as I can tell. Simply setting the environment variable is enough.
But I've been using `npx playwright`, which I think is similar to `poetry run`, as in, it sets up the environment automatically. So it'll grab the correct node (on NixOS at least) and go from there.

What I've been doing so far is is the following
`git checkout your fork+branch`
`nix-shell -A playwright`
`code .` (so vscode picks up the environment)
and everything else simply works, both cli and the vscode runner/debugger

except for Firefox, I really have not been able to figure out how to get that running :)
