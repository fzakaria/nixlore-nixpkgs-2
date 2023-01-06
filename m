From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-public-api: 0.24.1 -> 0.26.0
Date: Fri, 06 Jan 2023 14:01:07 +0000
Message-ID: <206365.c1373683988@nixpkgs.nixlore.dev>
In-Reply-To: <206365@nixpkgs.nixlore.dev>
References: <206365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206365#issuecomment-1373683988
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build fails and it is a regression, I imagine *conditionally* adding `darwin.apple_sdk.frameworks.Security` to `buildInputs` can fix the build (I don't have darwin machine right now, maybe more stuff are needed, you can follow the advice from ofborg for what is missing).

Note that due to [some cross-compilation issue](//github.com/NixOS/nixpkgs/issues/204303), there is [ongoing](//github.com/NixOS/nixpkgs/pull/205703) "remove inherit (darwin)s from all-packages.nix".
