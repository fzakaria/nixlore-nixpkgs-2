From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option programs.neovim.enable is broken by hardcoded script path
Date: Tue, 03 Aug 2021 08:53:16 +0000
Message-ID: <132389.c891663620@nixpkgs.nixlore.dev>
In-Reply-To: <132389@nixpkgs.nixlore.dev>
References: <132389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132389#issuecomment-891663620
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow that's a regression I surely didn't see coming…

Looking at this, can't we just replace this with a [linkFarm](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/trivial-builders.nix#L341)?
That way we wouldn't have a random module depending on the internals of make-etc

Looks pretty possible to me since only `source` and `target` are passed to `make-etc.sh`

**Edit** This would break when someone uses wildcards in their sources… but I doubt anyone even knows about that feature, right?
