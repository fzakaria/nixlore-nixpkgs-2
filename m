From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hedgedoc does not build on master
Date: Sun, 05 Jun 2022 10:49:01 +0000
Message-ID: <176127.c1146782555@nixpkgs.nixlore.dev>
In-Reply-To: <176127@nixpkgs.nixlore.dev>
References: <176127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176127#issuecomment-1146782555
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`prepareAndInvokeNPM`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/node-env.nix#L357) which is used by `buildNodeDependencies` just sets `export HOME=$TMPDIR` which seems to be `/build` in practice.

Adding `export HOME=$TMPDIR` to the beginning of `buildPhase` fixes both `hedgedoc` as well as `jellyfin-web` (mentioned in related issue above) for me. 

As this issue seems to concern pretty much all node packages which call npm manually during their `buildPhase`, it might make sense to set HOME for all of them. Not sure yet whats the best way to do so.
