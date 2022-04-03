From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: allow overriding networkingOptions
Date: Sun, 03 Apr 2022 19:46:02 +0000
Message-ID: <167064.c1086935900@nixpkgs.nixlore.dev>
In-Reply-To: <167064@nixpkgs.nixlore.dev>
References: <167064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167064#issuecomment-1086935900
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which hasn't been possible since https://github.com/NixOS/nixpkgs/commit/b8bfc81d5b2d88b734a311f712fc0ba2b267f9e0.

Well, I did change the behavior but it's not impossible: you just have to use `lib.mkForce`.
In fact, I think it's better this way: changing `networkingOptions` easily brings unintended consequences and mandating a `lib.mkForce` make you think twice.
