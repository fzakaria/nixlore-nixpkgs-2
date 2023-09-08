From: "shuni64" <shuni64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitoxide 0.29.0
Date: Fri, 08 Sep 2023 15:48:42 +0000
Message-ID: <253911.c1711874982@nixpkgs.nixlore.dev>
In-Reply-To: <253911@nixpkgs.nixlore.dev>
References: <253911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253911#issuecomment-1711874982
X-GitHub-Login: shuni64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A git bisect reveals that the build broke with 8522d789be48eb151be33f2c5053f425158ec4f2, which effectively enabled cargo-auditable for this package.

The problem seems to be that cargo-auditable assumes that all `--cfg` feature flags passed to rustc are public features, but cargo also generates these for internal dependencies (https://github.com/rust-secure-code/cargo-auditable/issues/124).

A proper fix would have to be in cargo-auditable or cargo itself, but workarounds include disabling cargo-auditable or patching `Cargo.toml` to expose these features as public.
