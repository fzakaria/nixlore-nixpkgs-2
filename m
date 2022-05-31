From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rmfuse: don't use poetry2nix
Date: Tue, 31 May 2022 19:54:36 +0000
Message-ID: <175552.c1142582792@nixpkgs.nixlore.dev>
In-Reply-To: <175552@nixpkgs.nixlore.dev>
References: <175552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175552#issuecomment-1142582792
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dotlambda I am wondering how this concern is addressed in `buildRustPackage` which similarly uses the lock file to pull deps down and is used for almost all Rust packages.

`buildRustPackage` suffers from the same problems.

> Is there some type of CVE scanning done in-loop there that poetry2nix does not yet implement, and if so, do you think we would be able to extend poetry2nix to implement similar functionality?

There is a way to manually scan for vulnerabilities: https://github.com/NixOS/nixpkgs/issues/141368.
I assume somthing similar could be done for poetry using e.g. https://github.com/opeco17/poetry-audit-plugin.
