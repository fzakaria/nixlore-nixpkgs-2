From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python interpreter ignores `.pth` in certain circumstances on current unstable
Date: Mon, 07 Aug 2023 07:10:39 +0000
Message-ID: <247555.c1667309688@nixpkgs.nixlore.dev>
In-Reply-To: <247555@nixpkgs.nixlore.dev>
References: <247555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247555#issuecomment-1667309688
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's ignored because when using `nix-shell` you use `PYTHONPATH` and `.pth` are not recursed into through `PYTHONPATH`. For that, the folder containing the `.pth` needs to be part of a site directory (see `site.addsitedir`. We could try changing to `NIX_PYTHONPATH` instead which uses site to process.
