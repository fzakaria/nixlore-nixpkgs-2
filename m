From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add listFilesRecursive function to filesystem
Date: Wed, 21 Oct 2020 15:44:51 +0000
Message-ID: <101096.c713671012@nixpkgs.nixlore.dev>
In-Reply-To: <101096@nixpkgs.nixlore.dev>
References: <101096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101096#issuecomment-713671012
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, it is because you can’t know what is in the result of a build before you build it, but the evaluation is a distinct phase before any building happens.
> […](#)
> On Tue, Oct 20, 2020, at 7:28 PM, Farid Zakaria wrote: > Note that: >> This is useful if you want to easily iterate or concatStringsSep the list offiles all found within a directory. (i.e. when constructing Java's CLASSPATH) > sounds likely to create accidental import from derivation. Can you elaborate ? Is it because the returned lists are PATH and not string ? — You are receiving this because you commented. Reply to this email directly, view it on GitHub <[#101096 (comment)](https://github.com/NixOS/nixpkgs/pull/101096#issuecomment-713196586)>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAASXLBCFURKPDJXLFJ2FWTSLYMIHANCNFSM4SWYGOPQ>.

For anyone curious about @grahamc feedback I wrote a little writeup on it https://fzakaria.com/2020/10/20/nix-parallelism-import-from-derivation.html

@edolstra I had the same intention as @Infinisil that the filtering can always happen afterwards on the full list.
Happy to augment it though.
Funny you mentioned `readTree` since that was my first draft of the function name before renaming it to `recursive` with feedback on this PR to match other parts of nixpkgs (mapAttrsRecursive); so even when trying to align names we fail ;)

Happy to make any changes we land on.
