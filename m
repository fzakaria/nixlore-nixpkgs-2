From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mini-graph-card: init at v0.9.3; mini-media-player: init at v1.8.1
Date: Sat, 30 May 2020 00:04:12 +0000
Message-ID: <89136.c636241941@nixpkgs.nixlore.dev>
In-Reply-To: <89136@nixpkgs.nixlore.dev>
References: <89136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89136#issuecomment-636241941
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried quickly to move it into nodePackages, but that's not really working, since the package needs it's development dependencies to be built and nodePackages (rightfully) don't include that.

The npmjs version of these packages are immensly outdated, so I can track the git version. But then I'd need to overwrite `"mini-graph-card-git+https://github.com/kalkih/mini-graph-card.git#v0.9.3" ` in `default-v10.nix`, which carries another version reference, which puts burden on other maintainers, when `generate.sh` is called. 

Node is just a very dissatisfactory ecosystem. I'll probably try out NUR next.
