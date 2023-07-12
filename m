From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: add sri-hash to output
Date: Wed, 12 Jul 2023 10:41:38 +0000
Message-ID: <240939.c1632269453@nixpkgs.nixlore.dev>
In-Reply-To: <240939@nixpkgs.nixlore.dev>
References: <240939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240939#issuecomment-1632269453
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know what they are and we are already using them in some fetchers, therefore, what is this PR is going to bring on the table then?

nix-prefetch-git already output the non-sri hash in its json output. But let's suppose that you are implementing an update-script of a package that it's already using sri, you'll either have to revert it back to non-sri, or call nix-hash yourself to convert nix-prefetch-git output to sri. With this PR you won't need either.
