From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules: don't set trimpath for tests
Date: Fri, 12 Aug 2022 22:55:56 +0000
Message-ID: <182665.c1213575838@nixpkgs.nixlore.dev>
In-Reply-To: <182665@nixpkgs.nixlore.dev>
References: <182665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182665#issuecomment-1213575838
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would it make sense to restore `-trimpath` after the `checkPhase`?

I don't think so. `localtime` was incorrectly packaged anyway, it should have already been using a separate buildPhase. Also shouldn't have been building and just ignoring the binaries produced by the `buildGoModule` default buildPhase.
