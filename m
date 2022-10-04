From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils.packdir: better merge of plugins
Date: Tue, 04 Oct 2022 20:27:31 +0000
Message-ID: <193323.c1267538913@nixpkgs.nixlore.dev>
In-Reply-To: <193323@nixpkgs.nixlore.dev>
References: <193323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193323#issuecomment-1267538913
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just broke me too, requiring use of the Nix debugger to figure out what plugin was broken (and subsequently finding its definition in my configuration).

Unless we actually require the version, this should use `lib.getName drv` instead of `drv.pname`. In fact, even if we do require the version, that should be done with `lib.getName` and `lib.getVersion`.
