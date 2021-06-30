From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Wed, 30 Jun 2021 17:43:54 +0000
Message-ID: <128749.c871604559@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-871604559
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What does this do that [npmlock2nix](https://github.com/tweag/npmlock2nix) (or one of the other 20 attempts to do npm things with nix) doesn't?
> 
> I think npmlock2nix is doing import from derivation, which this tool does not.

Also this tool doesn't attempt to parse the `package.json` / `package-lock.json` or otherwise Nixify the dependencies at all - It simply delegates the fetching to the actual `npm`, since [`npm ci`](https://blog.npmjs.org/post/171556855892/introducing-npm-ci-for-faster-more-reliable.html) provides the reproducibility we need, which is why I compared it to `fetchCargoTarball` (used internally by `buildRustPackage`) which does the same thing but with `cargo`.
