From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix depends on openssl.bin
Date: Wed, 28 Apr 2021 12:42:23 +0000
Message-ID: <120948.c828423292@nixpkgs.nixlore.dev>
In-Reply-To: <120948@nixpkgs.nixlore.dev>
References: <120948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120948#issuecomment-828423292
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe dev depending on bin is intended

I don't think it is intended. It's just the default which was not changed here. In fact, when I inspected `dev` I did not find any other reference to `bin` than in `nix-support/propagated-build-inputs`. So I think it should be safe to remove `bin` from `propagatedBuildOutputs` like in the above patch. Unfortunately, properly testing this would trigger a rebuild of pretty much *all* of nixpkgs.
