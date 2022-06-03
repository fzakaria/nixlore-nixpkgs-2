From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runitor: 0.9.2 -> 0.10.0
Date: Fri, 03 Jun 2022 01:09:09 +0000
Message-ID: <175973.c1145492720@nixpkgs.nixlore.dev>
In-Reply-To: <175973@nixpkgs.nixlore.dev>
References: <175973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175973#issuecomment-1145492720
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. I believe I found the reason why this is failing under Linux AArch64. The OfBorg aarch64 runner is ~~likely binfmt emulated via Qemu or running on a rather wimpy CPU~~ slower than expected. 50ms simply was not enough to complete a TLS handshake over loopback networking.

Removing the TODO entry for @cole-h; nothing to investigate in OfBorg.
