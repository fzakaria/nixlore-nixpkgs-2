From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] SDL_compat: init at 1.2.52
Date: Tue, 11 Oct 2022 07:33:45 +0000
Message-ID: <172299.c1274220686@nixpkgs.nixlore.dev>
In-Reply-To: <172299@nixpkgs.nixlore.dev>
References: <172299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172299#issuecomment-1274220686
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  The only con would be if they all need to be reverted in one go, which is highly unlikely.
>
> If SDL_compat does not work on some system combination which you didn’t test but is highly popular then they all would need to be reverted if the problem is
> not easily fixable. I don’t believe that this is highly unlikely but also not very likely.

Let me try to explain this in a different way.

a. This tree-wide change *should* be done irrespectively of us choosing to include SDL_compat or not, let alone switch `SDL' over to use `SDL_compat'.
b. Some of these changes *might* be wrong. Not all, some. One example is a reference to `SDL.out' which has been replaced by `getLib SDL'.
c. We *definitely* don’t want to undo them all. Changing `SDL.dev'  to `getDev SDL' is going to be fine and is in no way related to the change above.
d. These changes can be done in isolation. No eval errors as a consequence of not doing them all.

Maybe it’s my use of the word `tree-wide' that caused the confusion.

> That you know that the change was treewide and not necessarily every application was tested because it should universally work. It makes reverting,
> cherry-picking and iterating on it easier and you can’t easily miss one commit when reverting. ofborg is not perfect and will not catch every error.

But we don’t *want* to revert them all. You would only want to revert the problematic ones (if any).
