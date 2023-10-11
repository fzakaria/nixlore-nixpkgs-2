From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `prefetch-npm-deps` and `npmBuildPackage` fail to resolve npm dependencies
Date: Wed, 11 Oct 2023 20:26:45 +0000
Message-ID: <260331.c1758483160@nixpkgs.nixlore.dev>
In-Reply-To: <260331@nixpkgs.nixlore.dev>
References: <260331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260331#issuecomment-1758483160
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're getting the error messages from the older ureq fetcher. I looked at your flake and I noticed it is using an old version of nixpkgs, because it seems this line was typo'd as `github:NixOS/nixpkgs/23.05` instead of `github:NixOS/nixpkgs/nixos-23.05`:

https://github.com/dukeofcool199/astrojs-nix/blob/a56caea3113b0910301b85528982a8e041f2b516/flake.nix#L3

Can you fix that, `nix flake update`, and try again?
