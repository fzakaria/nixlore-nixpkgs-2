From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve support for the rr debugger in nixos containers
Date: Sun, 04 Oct 2020 14:55:40 +0000
Message-ID: <99535.c703267331@nixpkgs.nixlore.dev>
In-Reply-To: <99535@nixpkgs.nixlore.dev>
References: <99535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99535#issuecomment-703267331
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Syscall filter set definitions, including `@default` can be found at https://github.com/systemd/systemd/blob/efb536d0cbe2e58f80e501d19999928c75e08f6a/src/shared/seccomp-util.c#L255 . 

The name resolution functionality appears to be implemented in seccomp_parse_syscall_filter in seccomp-util.c via https://man7.org/linux/man-pages/man3/seccomp_syscall_resolve_name.3.html m which doesn't seem to resolve things like "1000".

This means whitelisting rr syscall numbers is is impossible, and this issue is blocked untile at least one of the following:
- systemd implements unfiltered nspawn
- systemd implements syscall number parsing
- seccomp implements accepting integers as strings
