From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't set NIX_LIB*_IN_SELF_RPATH by default
Date: Mon, 03 Apr 2023 17:25:17 +0000
Message-ID: <223861.c1494705581@nixpkgs.nixlore.dev>
In-Reply-To: <223861@nixpkgs.nixlore.dev>
References: <223861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223861#issuecomment-1494705581
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally use `config.contentAddressedByDefault = true;` when I'm doing benign changes against `stdenv` and expect no/little binary changes even if derivations change a lot.
>

I considered enabling content-adressing, however it's my understanding it won't help because this PR *does* change the binaries (in particular, `rpath`s will shorten when built from x86_64-linux).
