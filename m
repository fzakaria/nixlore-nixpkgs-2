From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 18:36:57 +0000
Message-ID: <259039.c1747437174@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1747437174
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does musl unset `LD_PRELOAD` and the like with `AT_SECURE`? Otherwise this will introduce a trivially exploitable privilege escalation in the capability wrapper.

It doesn't look like it. We probably want to cover the full set of variables listed in sysdeps/generic/unsecvars.h, which includes GLIBC_TUNABLES.
