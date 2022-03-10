From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/github-runner: Improve description of `url`
Date: Thu, 10 Mar 2022 10:52:51 +0000
Message-ID: <163547.c1063921681@nixpkgs.nixlore.dev>
In-Reply-To: <163547@nixpkgs.nixlore.dev>
References: <163547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163547#issuecomment-1063921681
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PAT support has been added to the runner end of last year iirc, but you are right that wouldn’t help much for the organization tokens.

That shouldn't be a problem: using an appropriately scoped PAT, you can query a registration token on a per repository level and also on an organization level. Still, there are good reasons you might not want to deploy a powerful PAT on a machine executing the GitHub Actions runner. Therefore, we should keep supporting the expiring registration tokens. Nevertheless, refactoring/rewriting the current module as well as introducing support for PATs is a good and appreciated idea.

> Most of this debugging was that the github-runner codebase is truly not very good (I had to read a nontrivial amount of it and work with their horrible logging scheme to figure out why the NotFound error was thrown), and that apparently the (completely undocumented) registration endpoint changed behavior in the meantime.

What should I say—you're just right here.
