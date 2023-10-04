From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 19:38:14 +0000
Message-ID: <259039.c1747520686@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1747520686
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The comment is not quite accurate. The setuid wrappers are not affected because the wrapped program still gets `AT_SECURE=1`. But the capability wrappers don't (due to the very hacky way they work), and there are things in nixpkgs which have pretty dangerous capabilities (right now, one with `CAP_FOWNER`, and the other with `CAP_SYS_ADMIN`).

I've improved the comment, and also explicitly covered `MALLOC_CHECK_`, which is conditionally unset (based on `/etc/suid-debug`'s existence/accessibility) in the glibc `UNSECURE_ENVVARS` code.
