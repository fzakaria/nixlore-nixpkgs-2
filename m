From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixos/sourcehut: fix module and update
Date: Tue, 14 Mar 2023 03:21:46 +0000
Message-ID: <202608.c1467292549@nixpkgs.nixlore.dev>
In-Reply-To: <202608@nixpkgs.nixlore.dev>
References: <202608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202608#issuecomment-1467292549
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey might I ask why you marked this as a draft?

Well, this doesn't apply anymore. So I tried to rebase this on current master, solve the conflicts and update the packages to their latest versions (as this PR is almost half a year old now). Then I noticed that
* not a single package builds anymore, upstream changed everything
* after fixing the builds, nothing works anymore
* I have no clue why the version in this PR works as well as it does.

Each service (gitsrht, hgsrt, buildsrht, todosrht …) has its own client-id and secret which are supposed to go into the oauth database of metasrht. We never did that and it wasn't really an issue, but now it is and the web interfaces don't work anymore. Since the oauth keys belong to users, in order to put the service oauth keys into the database, we need to also declaratively provision an admin user we can assign these keys to. The nixos module with the dozens of different services (up to 4 per "sourcehut service") and different PreExec-tasks (initializing the databases, generating the config.inis with the secrets plugged in etc) is already quite complicated and I wasn't sure what the best way to do this is.

While I'm sure that it's possible to fix this, because of the complexity of the project, rate of upstream changes, lack of documentation and generally no interest in the nixos community (after all, the sourcehut module in nixos is completely broken for a long time now), it's hard to find people willing to review changes that would be neccessary to make this work. Every few months when upstream breaks everything again.

I think that the best way to use sourcehut on nixos would be to 
* massively simplify the module to be in a position to better react to upstream changes. For example I'd get rid of the different per service configs and drop the redis unix socket defaults since upstream doesn't use these and it's somewhere between fiddly and impossible to use (the different services expect different formats of the unix-socket uri or don't support unix sockets at all)
* maintain it as a flake outside of nixpkgs.

I might attempt this when I feel more motivated.
