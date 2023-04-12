From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter vendorHashes are nondeterministic
Date: Wed, 12 Apr 2023 17:21:45 +0000
Message-ID: <211606.c1505647545@nixpkgs.nixlore.dev>
In-Reply-To: <211606@nixpkgs.nixlore.dev>
References: <211606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211606#issuecomment-1505647545
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think a good first plan would be to throw an error if there are git dependencies, forcing maintainers to fetchgit themselves and patch pubspec.yaml for a path-based dep

We could go a step further and just ask for an attribute set of package names to `fetchgit` hashes, and then use the fields from the pubspec to call `fetchgit` with the provided hash. This would have the cost of missing out on optimizations provided by service-specific fetchers like `fetchFromGitHub`, though. I wonder if there's some sort of function that can recognize specific URLs? [`nurl` has a Rust implementation of such a function.](https://github.com/nix-community/nurl/blob/467866aa7a52016261e008e9505a2a700262b02f/src/main.rs#L88)
