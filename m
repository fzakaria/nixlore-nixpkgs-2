From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `nix-prefetch-url --unpack` command and `fetchzip` derivation do not agree on the sha256
Date: Mon, 01 Feb 2021 12:48:42 +0000
Message-ID: <111508.c770832252@nixpkgs.nixlore.dev>
In-Reply-To: <111508@nixpkgs.nixlore.dev>
References: <111508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111508#issuecomment-770832252
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchzip` applies some additional normalization to the files.  This is actually common to most fetchers.  In my opinion `nix-prefetch-url` should just be removed, because it just leads to a lot of confusion for users.   Instead you can just apply the TOFU principle, i.e. supply an invalid hash and then use the one that Nix tells you.

Alternatively you can have a look at https://github.com/msteen/nix-prefetch which provides methods for all the different fetchers and takes into account the required normalizations.
