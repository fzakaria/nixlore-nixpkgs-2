From: "apeschar" <apeschar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: enable keylocation=http://
Date: Wed, 19 Apr 2023 17:28:50 +0000
Message-ID: <226871.c1515107828@nixpkgs.nixlore.dev>
In-Reply-To: <226871@nixpkgs.nixlore.dev>
References: <226871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226871#issuecomment-1515107828
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is not done, the zfs binary will not be linked to libcurl, but
instead use dl functions to locate and load libcurl.so at runtime. This
means the zfs binary is not linked against and does not directly depend on
the cURL that it was built with, and it doesn't work because in Nix it
won't find libcurl.so in the places it looks for.

In other words the dynamic loading is not compatible with the normal Nix
way of directly referencing dependencies.

Does this make sense to you? I can add a condensed version of the above to
a comment in the source code.

On Wed 19 Apr 2023 at 19:12 Ryan Lahfa ***@***.***> wrote:

> ***@***.**** requested changes on this pull request.
>
> This change seems mostly fine and interesting, thank you for the test. I
> would need a comment/explanation (in the code ideally) for why we disable
> the dynamic loading of libcurl.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/226871#pullrequestreview-1392432597>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAA6AYJCIQJXRADBSYYR2XDXCAFIRANCNFSM6AAAAAAXCX5N7E>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
--
Best regards,
Met vriendelijke groet,
Albert Peschar
