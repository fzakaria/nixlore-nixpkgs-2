From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskellPackages: update stackage and hackage
Date: Tue, 26 Jul 2022 11:25:57 +0000
Message-ID: <182400.c1195358816@nixpkgs.nixlore.dev>
In-Reply-To: <182400@nixpkgs.nixlore.dev>
References: <182400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182400#issuecomment-1195358816
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @robx `hasql-dynamic-statements` [broke again](https://hydra.nixos.org/build/184882950/nixlog/2), is this a pure constraints issue? Do we just need to downgrade `hasql-dynamic-statements`?

It looks like we just got new `hasql` releases. `hasql-1.6` and `hasql-dynamic-statements-0.3.1.2` were uploaded to hackage on 2022-07-20, and the latter requires the former. From the error it looks like nixpkgs kept the old `hasql` version while pulling in the new `hasql-dynamic-statements`?

EDIT: Ah I suppose the problem is that `hasql` is in stackage LTS, which holds it back at `1.5`, while `hasql-dynamic-statements` isn't in stackage LTS (probably due to the same issues that caused it to be broken in nixpkgs before). Not sure what's the best way forward here, I guess we could just wait for `hasql-dynamic-statements` to make it into stackage LTS again?
