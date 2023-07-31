From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutar: disable fortify3 hardening flag
Date: Mon, 31 Jul 2023 18:21:38 +0000
Message-ID: <246134.c1658921334@nixpkgs.nixlore.dev>
In-Reply-To: <246134@nixpkgs.nixlore.dev>
References: <246134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246134#issuecomment-1658921334
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That line is fine. This isn't entirely the platform to discuss the ins and outs of a bug in fakechroot, but i'll do it anyways:

The _FORTIFY_SOURCE define is needed to induce glibc into introducing the definition of `__readlink_chk`. The `nextcall` for `__readlink_chk` reuses the buflen as passed in by the program while reading into a buffer the size of `FAKECHROOT_PATH_MAX-1`. as `FAKECHROOT_PATH_MAX-1 (bufsiz) > 4 (buflen)`, glibc assumes that the buffer was in fact only 4 bytes long, and crashes the program, as it seems someone just tried to overflow the buffer. The fix would be to just use `FAKECHROOT_PATH_MAX-1` instead of `buflen`, as well as manually check for `bufsiz > buflen` (except when `buflen == -1`).
