From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Wed, 15 Sep 2021 03:23:42 +0000
Message-ID: <127790.c919668201@nixpkgs.nixlore.dev>
In-Reply-To: <127790@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#issuecomment-919668201
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's still early days, I have some issues to sort out (CRAN deletes packages and this causes problems) and before any automated PRs happen will need to sort out hydra so all the packages are built. I personally would want at least monthly updates since CRAN moves pretty quickly. If we select some "core packages" then we could generate a PR whenever they change (and successfully build).
> 
> Feel free to use my branch, I intend to keep it updating daily.

Yes, CRAN deletes packages, and that messes with `default.nix`, when a package was manually fixed but is now gone. The only way to automate the fixes would be to inspect the system requirements for a package, but they aren't enforced by CRAN.

Would "conserving" dropped packages be OK? Basically, keep the last version that we hashed even if it is removed from CRAN? I think that would be simple to implement in `generate-R-packages`.
