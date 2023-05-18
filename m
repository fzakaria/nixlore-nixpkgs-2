From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck2: init at unstable-2023-05-17
Date: Thu, 18 May 2023 00:03:44 +0000
Message-ID: <232471.c1552232721@nixpkgs.nixlore.dev>
In-Reply-To: <232471@nixpkgs.nixlore.dev>
References: <232471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232471#issuecomment-1552232721
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use of `RUSTC_BOOTSTRAP` has always made me uneasy frankly. I don't like using it. Also, buck2 has surfaced some ICEs in various nightly versions, so the version chosen in the `rust-toolchain` file is not for no reason, I think. That's not a hard rejection out of hand, but we should also open an issue upstream about the possibility of targeting a stable compiler release first. If things start breaking because it's fragile or a new stable release introduces some change that causes a failure, that would be unfortunate.

What might be better in the very short term is to instead just contribute a package to the upstream `flake.nix` file. Right now, it only provides a `devShell` so you can compile a buck2 binary. But it should also provide a buck2 package itself. Then, users of flakes can simply add it as a dependency for their own projects.

Eventually we'll have to bite the bullet on this package though, because if something else that we want to package starts requiring `buck2` itself, there's no way around it.
