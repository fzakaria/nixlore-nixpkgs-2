From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mixRelease: integrate mix2nix
Date: Thu, 20 May 2021 14:04:46 +0000
Message-ID: <123606.c845153971@nixpkgs.nixlore.dev>
In-Reply-To: <123606@nixpkgs.nixlore.dev>
References: <123606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123606#issuecomment-845153971
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @dlesl that is would be better to replace `mixNixDeps` with `buildInputs`:

1. It makes it easier to use independently compiled dependencies without something like mix2nix.
2. It gives more control over which dependencies are included. mix2nix adds dev and test dependencies to the package set, which will likely not be wanted in a release.
3. It matches expectations about how dependencies are passed into a package expression more generally.

I tested this to make sure that all needed dependencies are still bundled with the release, even when only direct dependencies are added to buildInputs. It does.

I don't understand how this would require removing mixFodDeps. I agree with @minijackson that the FOD is the only practical way of managing a something with 100+ dependencies. I just don't think we have to choose only one approach.
