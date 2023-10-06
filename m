From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Fri, 06 Oct 2023 06:12:46 +0000
Message-ID: <259039.c1750037542@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1750037542
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * All indications so far are that the only known exploit for this vulnerability does not impact NixOS or Nix built binaries, since we build roughly everything with an rpath (which Qualys has said they haven't found a way to make their exploit work against, since it relies on overwriting the default rpath value).
>       
>       * It's speculation, but not ungrounded, and I've yet to see evidence against it.
>       * If there's another way to exploit this, by the time it gets found the patch will likely have made it to channels.

FWIW (I already mentioned this in the security discussion channel), the advisory also contains this paragraph describing an alternative (and likely simpler) way to exploit this:

> - or replace the first GLIBC_TUNABLES with a GLIBC_TUNABLES that
>  contains dangerous (SXID_ERASE) tunables, which were previously
>  removed by parse_tunables() -- although this seems promising at first,
>  exploiting such a replacement would require a SUID-root program that
>  setuid(0)s and execve()s another program with a preserved environment
>  (to process the dangerous GLIBC_TUNABLES as root, but without
>  __libc_enable_secure).

What "SUID-root program that setuid(0)s and execve()s" really means is "program that doesn't drop privileges and executes something without triggering AT_SECURE". And our capability wrapper does exactly that.
