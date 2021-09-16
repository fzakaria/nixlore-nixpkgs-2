From: "hgmich" <hgmich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flakes devShells recently broke with weird error
Date: Thu, 16 Sep 2021 16:16:48 +0000
Message-ID: <138157.c921043273@nixpkgs.nixlore.dev>
In-Reply-To: <138157@nixpkgs.nixlore.dev>
References: <138157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138157#issuecomment-921043273
X-GitHub-Login: hgmich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause of this seems to be the Flake profile containing a `bashFunction` for `isMachO` which contains unescaped bytes which are not valid UTF-8 codepoints: https://github.com/NixOS/nix/issues/4984#issuecomment-920009845
