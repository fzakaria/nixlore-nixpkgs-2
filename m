From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 20:02:17 +0000
Message-ID: <259039.c1747555146@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1747555146
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like we also need to cover the `MALLOC_*` env vars explicitly, since those are legacy ways to set tunables relevant to memory allocation, which might affect exploitability of privileged executables.
> 
> They are unset in `elf/dl-tunables.c:__tunables_init` in glibc when in secure mode.

Good catch, and my comment from above about things being added in updated versions also applies to this one.
