From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets.plugins.{alternative,copyartifacts}: fix evaluation
Date: Tue, 19 Jan 2021 13:48:31 +0000
Message-ID: <109679.c762849912@nixpkgs.nixlore.dev>
In-Reply-To: <109679@nixpkgs.nixlore.dev>
References: <109679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109679#issuecomment-762849912
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thats because it is not evaluated by ofborg.

this is a bug in the beets expression: hydra doesn't evaluate or build them and ofborg tries to evaluate everything Hydra does. Please, for the long term sustainability of the project, don't just move past these sorts of issues and help us find systemic fixes.

I think we need in the list of all packages:

> beetsPlugins = lib.recurseIntoAttrs beets.plugins;
