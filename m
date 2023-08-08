From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: split tex output for use with texlive.combine
Date: Tue, 08 Aug 2023 11:11:58 +0000
Message-ID: <247359.r1567060797@nixpkgs.nixlore.dev>
In-Reply-To: <247359@nixpkgs.nixlore.dev>
References: <247359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247359#pullrequestreview-1567060797
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I confirmed that this fixes the problem with the following steps:

1. `nix-channel --add https://github.com/xworld21/nixpkgs/archive/refs/heads/R-sweave-tex.tar.gz nixpkgs`
2. `nix-channel --update`
3. `nix-shell -p R 'texlive.combine { inherit (texlive) scheme-small; inherit R; }'`
4. Check if `kpsewhere Sweave.sty` finds a path to Sweave.sty
5. Check if the steps in https://github.com/NixOS/nixpkgs/issues/21952 succeeds

Reviewed-by: omasanori <omasanori@users.noreply.github.com>
