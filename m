From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfirewalled Elixir services potentially vulnerable to RCE due to surprising shell scripts
Date: Thu, 15 Jul 2021 11:18:06 +0000
Message-ID: <130244.c880612582@nixpkgs.nixlore.dev>
In-Reply-To: <130244@nixpkgs.nixlore.dev>
References: <130244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130244#issuecomment-880612582
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch!

We could potentially force people to set a RELEASE_COOKIE, but since we don't have a way to set "proper" secrets then a nix assertion is probably not the best here.
It seems to me a good solution would be to enable upstream applications to read the release cookie from a file. Then just pass the file location through an environment variable. The plausible guys are pretty open, and if you tell them it's a security issue, I'm sure they would be up to merging it.

Regarding configuring the listening address, I'm not sure how easy that will be. From what I know, every release starts epmd, which is the thing responsible for connecting the nodes and coordinating. It runs on port 4369 (out of memory). If that port is not open, then nodes won't be able to connect together (epmd is just marked as a zombie process).
If you wanted, you could specify `-no_epmd` inside the https://github.com/plausible/analytics/blob/master/rel/vm.args.eex
https://erlang.org/doc/man/erl.html
and it wouldn't start epmd disabling the distributed aspect. That would belong upstream though.
