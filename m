From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix build for dotnet-sdk versions below 6
Date: Thu, 11 Aug 2022 09:43:29 +0000
Message-ID: <185021.r1069448553@nixpkgs.nixlore.dev>
In-Reply-To: <185021@nixpkgs.nixlore.dev>
References: <185021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185021#pullrequestreview-1069448553
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi @mdarocha,

Thanks for your patch, it addresses an issue I have discovered with #185327. Two questions from my side:

1. Are you sure this syntax is not deprecated, and will not become invalid in the future. If that's the case, we should match against the tools version and use the proper one.

2. The same flags are set in dotnet-install-hook.sh, but you changed them at only one place. Is that on purpose ? Did you try you PR on affected packages ?

To test a change like this, you can use nix-review (nixpkgs-review) to get a summary of which packages fail to build.
