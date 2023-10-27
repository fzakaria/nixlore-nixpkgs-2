From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: Add a NIX_LD_SO_CACHE environment variable to glibc
Date: Fri, 27 Oct 2023 07:51:50 +0000
Message-ID: <248777.c1782462855@nixpkgs.nixlore.dev>
In-Reply-To: <248777@nixpkgs.nixlore.dev>
References: <248777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1782462855
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend sending an email explaining the whole problem and situation
and trying to convince them of re-introducing something like RPATH (not
RUNPATH).

Le ven. 27 oct. 2023, 09:47, Someone ***@***.***> a écrit :

> Nitpick: this should be "Nix-built in FHS runtime"
>
> 👍🏻 ❤️
>
> I haven't tried nix-ld myself, but it appears to be an example of the
> approach that I prefer: don't modify the "standard" linker/elf-interpreter;
> instead provide a modified one that is used if/when necessary.
>
> Yes and no: from the point of view of the FHS app, nix-ld "replaces"
> /lib64/ld-linux-x86-64.so.2, which is easy because it's linked impurely.
> We, otoh, link a concrete loader, and that's exactly what would (and
> should) be used in the FHS environment as in any other environment, so we
> likely want it to support an escape hatch in the lines of
> LD_FALLBACK_LIBRARY_PATH.
>
> So, what does the process of "talking to glibc people" look like if we
> want one of these solutions upstreamed?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1782456992>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRFZYFDLF2LCFK4VUALYBNRILAVCNFSM6AAAAAA3OEXVLCVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTOOBSGQ2TMOJZGI>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
