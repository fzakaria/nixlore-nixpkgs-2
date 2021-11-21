From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Sun, 21 Nov 2021 05:13:59 +0000
Message-ID: <146583.c974757439@nixpkgs.nixlore.dev>
In-Reply-To: <146583@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#issuecomment-974757439
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly is used from `llvmPackages`? `llvmPackages.llvm` should *also* be target agnostic, so we should start there.

The only case I know that it isn't is because we pull a header from `libbfd`, which in turn has conditional patches pulled from `binutils`. We should probably not have the conditional patches, but alas mass-rebuilds are annoying.
