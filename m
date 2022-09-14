From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner has a single HOME for concurrent jobs
Date: Wed, 14 Sep 2022 12:22:54 +0000
Message-ID: <191136.c1246684514@nixpkgs.nixlore.dev>
In-Reply-To: <191136@nixpkgs.nixlore.dev>
References: <191136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191136#issuecomment-1246684514
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's a design issue of gitlab-runner? It's a single process that handles the concurrency.

It might make sense to change the module to be the same as other runners (eg: GHA). Where you have N (user, worker) that each has a concurrency of 1.
