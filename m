From: "rgoulter" <rgoulter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim derivation failing on Darwin after libstdc++ dependency is added
Date: Wed, 26 Jan 2022 04:01:12 +0000
Message-ID: <156806.c1021839383@nixpkgs.nixlore.dev>
In-Reply-To: <156806@nixpkgs.nixlore.dev>
References: <156806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156806#issuecomment-1021839383
X-GitHub-Login: rgoulter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also discussion in https://github.com/NixOS/nixpkgs/pull/155688 (well, I believe it's fixed by: https://github.com/NixOS/nixpkgs/pull/156765)

Though, I worked around it with e.g.:
```
(wrapNeovim (neovim-unwrapped.overrideAttrs (oa: { NIX_LDFLAGS = []; })) { })
```
