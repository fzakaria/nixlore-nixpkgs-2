From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 20:07:01 +0000
Message-ID: <259039.c1747562851@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1747562851
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It looks like we also need to cover the `MALLOC_*` env vars explicitly, since those are legacy ways to set tunables relevant to memory allocation, which might affect exploitability of privileged executables.
> > They are unset in `elf/dl-tunables.c:__tunables_init` in glibc when in secure mode.

It looks like the only tunables that are actually `SXID_ERASE` (erase from env vars) and have env var aliases are `MALLOC_CHECK_` (explicitly covered) and `LD_HWCAP_MASK` (already included in `UNSECURE_ENVVARS`).

The other tunables are `SXID_IGNORE` (ignore in secure mode, but don't erase from environment variables), and thus not erased by the glibc version either. I think it's probably appropriately paranoid to explicitly unset these nevertheless (even if we don't end up going with musl), so that they can't be passed to setcap'd executables either.

> Good catch, and my comment from above about things being added in updated versions also applies to this one.

I expect that future additions will be in `GLIBC_TUNABLES`, since it appears that the environment variable aliases are considered legacy, so I don't think updates are as big a hazard as they appear.
