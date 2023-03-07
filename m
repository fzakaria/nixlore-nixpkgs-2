From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: fix lkl-hijack on aarch64 with gcc10+
Date: Tue, 07 Mar 2023 15:56:12 +0000
Message-ID: <220002.c1458411547@nixpkgs.nixlore.dev>
In-Reply-To: <220002@nixpkgs.nixlore.dev>
References: <220002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220002#issuecomment-1458411547
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was about to say it is a rebuild either way but not if we use `env = lib.optionalAttrs ...`.

I assume that x86 just doesn't use any features from the runtime library, but really it should always be linked because it _might_ use features from the runtime library maybe when different compiler settings are used or after a future gcc upgrade.

But no strong opinion, and I'm no expert and can not tell why this is even needed for liblkl-hijack.so but not for cptofs.
