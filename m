From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symlinkjoin: print warning when keeping existing file
Date: Wed, 29 Mar 2023 12:34:03 +0000
Message-ID: <214710.c1488518677@nixpkgs.nixlore.dev>
In-Reply-To: <214710@nixpkgs.nixlore.dev>
References: <214710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214710#issuecomment-1488518677
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `-silent` means that the warning is now printed in front of the harmless lines `lndir` generates for each directory it enters. Quoting the man page:

> The program displays the name of each subdirectory it enters, followed by a colon. The -silent option suppresses these messages. 

On the other hand, `-silent` doesn't suppress the warnings you are interested in (check out the [source code](https://gitlab.freedesktop.org/xorg/util/lndir/-/blob/master/lndir.c#L291-293)), so we should keep it.

However, the "existing file" messages are not the only messages lndir prints, even with `-silent`, so I'm not convinced the `sed` is really helpful: it might make other unrelated error messages more confusing. I think it would be better to send a patch upstream to change the warning to `%s: keeping existing link to %s` or something like that. EDIT: https://gitlab.freedesktop.org/xorg/util/lndir/-/merge_requests/6

IMO this should be reverted. EDIT: https://github.com/NixOS/nixpkgs/pull/223743
