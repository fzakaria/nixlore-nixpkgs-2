From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages: add jetson support
Date: Sat, 08 Jul 2023 20:22:47 +0000
Message-ID: <242050.c1627482438@nixpkgs.nixlore.dev>
In-Reply-To: <242050@nixpkgs.nixlore.dev>
References: <242050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242050#issuecomment-1627482438
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of a hard-coded list, we could form one from `gpus.nix`. I looked into this, we might want to replace `dontDefaultAfter` with something like `jetsonCompatible` and `jetsonOnly`?

Take a look at the changes I made to

- `gpus.nix`: https://github.com/NixOS/nixpkgs/pull/240498/files#diff-57a33fc57cb4d7f307b394db67c977419a609461e3f14023c66272ab70f46639
  - added `isJetson` flag
- `redist/extension.nix`: https://github.com/NixOS/nixpkgs/pull/240498/files#diff-3ff6fef61cbe9c56c8355bd97e17de5989cf60ff96668d44bf96c73c025d627dR82-R126
  - added logic to swap out redistributable package used when Jetson capabilities are requested
- `flags.nix`: https://github.com/NixOS/nixpkgs/pull/240498/files#diff-c5ba40fc7e3e3e088673e4224e920c837db69cf9e0da10eb7fe3b4a8647e1956
  - sanity-checking for Jetson capabilities; additional test cases

Overall, those changes allow us to build the user-requested Jetson capabilities. (They must be requested by the user through `config.cudaCapabilities` though, as Jetson capabilities are excluded by the `isDefault` predicate in `flags.nix`.)
