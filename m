From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: fix ini generators
Date: Mon, 13 Sep 2021 12:31:32 +0000
Message-ID: <137471.c918144422@nixpkgs.nixlore.dev>
In-Reply-To: <137471@nixpkgs.nixlore.dev>
References: <137471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137471#issuecomment-918144422
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lib.isDerivation is not a builtin and only checks if it is an attrset with { type = "derivation"; }, though i doubt that people actually use it as an attrset

That's a good issue to raise. Fundamentally, the nix type system is not extensible so we are bound to hit that issue with whatever structure we come up with on top. It would have been better if the "type" key was named "__type" to reduce the likelihood of the collision.
