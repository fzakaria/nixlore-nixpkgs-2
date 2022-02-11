From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: fix commit hash fetch for version string
Date: Fri, 11 Feb 2022 21:34:27 +0000
Message-ID: <159279.c1036643511@nixpkgs.nixlore.dev>
In-Reply-To: <159279@nixpkgs.nixlore.dev>
References: <159279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159279#issuecomment-1036643511
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only the `.git_commit` file that we create will be part of the final derivation hash. AFAIK the reproducibility problem comes from the fact that `.git` folder doesn't have a stable representation, therefore if you build the derivation using different versions of git you could end up with different `.git` contents and consequently a different derivation hash. Since we are not including the `.git` folder in the derivation and only a file whose contents we control there should be no reproducibility issues. FWIW this isn't a solution that I came up with, other packages do similar things, for example: https://github.com/NixOS/nixpkgs/blob/48d63e924a2666baf37f4f14a18f19347fbd54a2/pkgs/development/tools/misc/coreboot-toolchain/default.nix#L27-L32 https://github.com/NixOS/nixpkgs/blob/48d63e924a2666baf37f4f14a18f19347fbd54a2/pkgs/development/tools/misc/coreboot-toolchain/default.nix#L54
