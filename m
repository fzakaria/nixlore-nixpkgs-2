From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.stringLike: init
Date: Fri, 22 Sep 2023 10:11:44 +0000
Message-ID: <256353.c1731165865@nixpkgs.nixlore.dev>
In-Reply-To: <256353@nixpkgs.nixlore.dev>
References: <256353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256353#issuecomment-1731165865
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1 on "runtime" because it not defined in a purely Nix context, and even in a Nixpkgs context, a `dev` output would not be runtime (I guess), but I see no reason to distinguish it from other store paths. I don't see how that would be a useful distinction.

`stringLike` seems like a good alternative for types like `oneOf [str pathInStore package]`. Indeed that's quite broad, but that's often what we need in awkwardly generic places like environment variable values.

I don't believe having `stringLike` would be bad. If we have related alternatives, we can add them in follow-up PRs and document how they relate.
