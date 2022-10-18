From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: leave runner names as is
Date: Tue, 18 Oct 2022 23:12:35 +0000
Message-ID: <183667.c1283119326@nixpkgs.nixlore.dev>
In-Reply-To: <183667@nixpkgs.nixlore.dev>
References: <183667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183667#issuecomment-1283119326
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I tried to dabble with a simialr issue: when you register a runner with spaces in its name (possible if you use description submodule) then you runners never get unregistered because our bash scripts assume no space in names.
I've spent way too much time trying to fix this in bash but between the funky diff compareasons, gitlab-runner list displaying random invisible characters that break my regex etc I would like to put some python as well.
My PR idea is to:
- always encode the name, even in "description" (currently not the case, which breaks the whole logic of the module, my bad).
- rely on gitlab-runner --log-format json list to get the registered list
- unregister them via their tokens. I dont know why but my module fails unregistering runners even though the name is correct, it works when I launch it manually etc. Plus using token is more precise when looking at the logs. 

Some of my suffering logged at https://gitlab.com/gitlab-org/gitlab-runner/-/issues/29350
