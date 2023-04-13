From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: `ensure`-style options in NixOS modules
Date: Thu, 13 Apr 2023 07:17:18 +0000
Message-ID: <206467.c1506471264@nixpkgs.nixlore.dev>
In-Reply-To: <206467@nixpkgs.nixlore.dev>
References: <206467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-1506471264
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A non-example of this is services.postgresql.ensureUsers, it is possible to manually remove a PostgreSQL user and perform multiple rebuild switch without reviving the user in question, therefore, creating a drift between NixOS expression and the actual PostgreSQL configuration.

Wow, that's horribly broken. We cannot base the decision on whether we should (not) have `ensure*` options in NixOS based on that broken behaviour. I'd expect `ensure*` to reproducibly configure their little state area upon `nixos-rebuild`, while merging/allowing other state changes on the side. Like `users.mutableUsers = true`.

What's the alternative if we don't have `ensure*` options? Configure that state manually? :scream: (I came here because I was looking for a way to configure minio buckets declaratively -- I won't use it if I have to do manual configuration.)
